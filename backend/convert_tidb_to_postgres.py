#!/usr/bin/env python3
"""Offline TiDB/MySQL INSERT to PostgreSQL SQL converter. No DB connection."""
from __future__ import annotations
import json, re, sys
from pathlib import Path

BASE = Path(__file__).resolve().parent
SRC = BASE / "tidb-extracted"
OUT = BASE / "tidb-postgres-output"
DDL = BASE / "prisma" / "postgresql_init.sql"
BT = chr(96)
ESC = {"0":"\0","b":"\b","n":"\n","r":"\r","t":"\t","Z":"\x1a","\\":"\\","'":"'","\"":"\""}

def unescape(s):
    out=[]; i=0
    while i<len(s):
        if s[i]=="\\" and i+1<len(s):
            out.append(ESC.get(s[i+1],s[i+1])); i+=2
        elif s[i]=="'" and i+1<len(s) and s[i+1]=="'":
            out.append("'"); i+=2
        else: out.append(s[i]); i+=1
    return "".join(out)

def q(s): return "'" + s.replace("'","''") + "'"

def target_tables(text):
    result={}
    for m in re.finditer(r'CREATE\s+TABLE\s+"([^"]+)"\s*\(',text,re.I):
        name=m.group(1); i=m.end(); depth=1; quoted=False
        while i<len(text) and depth:
            c=text[i]
            if c=='"': quoted=not quoted
            elif not quoted:
                if c=="(": depth+=1
                elif c==")": depth-=1
            i+=1
        if depth: raise ValueError("Unclosed CREATE TABLE: "+name)
        cols=[]
        for line in text[m.end():i-1].splitlines():
            cm=re.match(r'^\s*"([^"]+)"\s+(.+?)\s*,?\s*$',line)
            if not cm: continue
            cn,rest=cm.group(1),cm.group(2).strip()
            tm=re.match(r'("[^"]+"|DOUBLE\s+PRECISION|CHARACTER\s+VARYING|TIMESTAMP(?:\s*\([^)]*\))?|TIME(?:\s*\([^)]*\))?|[A-Z][A-Z0-9_]*(?:\s*\([^)]*\))?)',rest,re.I)
            if not tm: raise ValueError(f"Cannot parse type {name}.{cn}: {rest}")
            cols.append({"name":cn,"type":tm.group(1).strip('"').upper()})
        if not cols: raise ValueError("No columns parsed: "+name)
        result[name.casefold()]={"name":name,"columns":cols}
    return result

def source_column_names(table_name):
    """Read positional INSERT column order from the matching TiDB CREATE TABLE file."""
    matches = []
    for schema_file in SRC.glob("stitchgrid_db.*-schema.sql"):
        text = schema_file.read_text(encoding="utf-8-sig")
        create = re.search(
            r'CREATE\s+TABLE\s+' + re.escape(BT) + r'([^' + re.escape(BT) + r']+)' + re.escape(BT) + r'\s*\(',
            text, re.I
        )
        if not create or create.group(1).casefold() != table_name.casefold():
            continue
        i = create.end()
        depth = 1
        quote = None
        while i < len(text) and depth:
            ch = text[i]
            if quote:
                if ch == "\\":
                    i += 2
                    continue
                if ch == quote:
                    quote = None
            elif ch == "'":
                quote = ch
            elif ch == "(":
                depth += 1
            elif ch == ")":
                depth -= 1
            i += 1
        body = text[create.end():i-1]
        names = []
        for line in body.splitlines():
            cm = re.match(r'^\s*' + re.escape(BT) + r'([^' + re.escape(BT) + r']+)' + re.escape(BT) + r'\s+', line)
            if cm:
                names.append(cm.group(1))
        matches.append((schema_file.name, names))
    if len(matches) != 1:
        raise ValueError(f"Expected one source schema for {table_name}; found {len(matches)}")
    return matches[0][1]


def skip(sql,i):
    n=len(sql)
    while i<n:
        if sql[i].isspace(): i+=1
        elif sql.startswith("/*",i):
            e=sql.find("*/",i+2)
            if e<0: raise ValueError("Unterminated comment")
            i=e+2
        elif sql.startswith("--",i) or sql[i]=="#":
            e=sql.find("\n",i+1); i=n if e<0 else e+1
        else: break
    return i

def locate(sql):
    pat = r'INSERT\s+INTO\s+' + re.escape(BT) + r'([^' + re.escape(BT) + r']+)' + re.escape(BT) + r'\s+VALUES\s*'
    ms=list(re.finditer(pat,sql,re.I))
    if len(ms)!=1: raise ValueError(f"Expected one INSERT; found {len(ms)}")
    m=ms[0]; table=m.group(1).strip(); i=m.end(); n=len(sql); count=0
    while True:
        i=skip(sql,i)
        if i>=n or sql[i]!="(": break
        i+=1; depth=0; quote=None
        while i<n:
            c=sql[i]
            if quote:
                if c=="\\": i+=2; continue
                if c==quote:
                    if i+1<n and sql[i+1]==quote: i+=2; continue
                    quote=None
                i+=1; continue
            if c in ("'",'"',BT): quote=c
            elif c=="(": depth+=1
            elif c==")":
                if depth==0: i+=1; count+=1; break
                depth-=1
            i+=1
        else: raise ValueError("Unterminated row")
        i=skip(sql,i)
        if i<n and sql[i]==";": i+=1; break
        if i<n and sql[i]==",": i+=1; continue
        if i>=n: break
        raise ValueError("Unexpected content after row: "+repr(sql[i:i+40]))
    if not count: raise ValueError("No rows found")
    return table,m.end(),i

def rows(sql,start,end):
    result=[]; i=start
    while i<end:
        i=skip(sql,i)
        if i>=end or sql[i]==";": break
        if sql[i]!="(": raise ValueError(f"Expected '(' at {i}")
        i+=1; row=[]; vstart=i; depth=0; quote=None
        while i<end:
            c=sql[i]
            if quote:
                if c=="\\": i+=2; continue
                if c==quote:
                    if i+1<end and sql[i+1]==quote: i+=2; continue
                    quote=None
                i+=1; continue
            if c in ("'",'"',BT): quote=c
            elif c=="(": depth+=1
            elif c==")":
                if depth==0: row.append(sql[vstart:i].strip()); i+=1; break
                depth-=1
            elif c=="," and depth==0:
                row.append(sql[vstart:i].strip()); vstart=i+1
            i+=1
        else: raise ValueError("Unterminated row values")
        result.append(row); i=skip(sql,i)
        if i<end and sql[i]==",": i+=1
        elif i<end and sql[i]==";": break
        elif i<end: raise ValueError("Unexpected token after row: "+repr(sql[i:i+40]))
    return result

def value(raw,typ):
    raw=raw.strip(); typ=typ.upper()
    if raw.upper()=="NULL": return "NULL"
    if len(raw)>=2 and raw[0]=="'" and raw[-1]=="'":
        s=unescape(raw[1:-1])
        if typ in ("BOOLEAN","BOOL"):
            if s=="0": return "FALSE"
            if s=="1": return "TRUE"
            if s.lower() in ("true","false"): return s.upper()
            raise ValueError("Invalid Boolean: "+repr(s))
        if typ=="JSONB":
            json.loads(s)
            return q(s)+"::jsonb"
        return q(s)
    if raw.upper() in ("TRUE","FALSE"): return raw.upper()
    if re.fullmatch(r"[-+]?\d+(?:\.\d+)?(?:[eE][-+]?\d+)?",raw):
        if typ in ("BOOLEAN","BOOL"):
            if raw=="0": return "FALSE"
            if raw=="1": return "TRUE"
            raise ValueError("Invalid numeric Boolean: "+raw)
        return raw
    raise ValueError("Unsupported literal: "+repr(raw[:100]))

def main():
    if not SRC.is_dir(): print("Missing source folder:",SRC); return 2
    if not DDL.is_file(): print("Missing PostgreSQL DDL:",DDL); return 2
    OUT.mkdir(parents=True,exist_ok=True)
    targets=target_tables(DDL.read_text(encoding="utf-8-sig"))
    files=sorted(p for p in SRC.glob("stitchgrid_db.*.sql")
                 if not p.name.lower().endswith("-schema.sql")
                 and "_prisma_migrations." not in p.name.lower())
    done=[]; failed=[]; total=0
    for f in files:
        try:
            sql=f.read_text(encoding="utf-8-sig")
            src_table,start,end=locate(sql)
            target=targets.get(src_table.casefold())
            if target is None: raise ValueError("Target table missing: "+src_table)
            data=rows(sql,start,end)
            source_cols=source_column_names(src_table)
            target_cols=target["columns"]
            if len(source_cols) != len(target_cols):
                raise ValueError(f"Source schema has {len(source_cols)} columns; target has {len(target_cols)}")
            target_by_name={c["name"].casefold():c for c in target_cols}
            if {n.casefold() for n in source_cols} != set(target_by_name):
                raise ValueError("Source and target column names do not match exactly")
            output=[]
            for rn,row in enumerate(data,1):
                if len(row)!=len(source_cols):
                    raise ValueError(f"Row {rn}: {len(row)} values vs {len(source_cols)} source columns")
                values_by_name={name.casefold():raw for name,raw in zip(source_cols,row)}
                converted=[]
                for col in target_cols:
                    raw=values_by_name[col["name"].casefold()]
                    converted.append(value(raw,col["type"]))
                output.append("("+", ".join(converted)+")")
            colsql=", ".join('"'+c["name"].replace('"','""')+'"' for c in target_cols)
            dest=OUT/(target["name"]+".sql")
            dest.write_text(f'INSERT INTO "{target["name"]}" ({colsql}) VALUES\n'+",\n".join(output)+";\n",encoding="utf-8")
            done.append({"source":f.name,"table":src_table,"rows":len(data),"output":dest.name})
            total+=len(data); print(f"OK   {src_table}: {len(data)} rows")
        except Exception as e:
            failed.append({"source":f.name,"error":str(e)}); print(f"FAIL {f.name}: {e}")
    report={"mode":"offline_only_no_database_connection","data_files":len(files),
            "converted_tables":len(done),"converted_rows":total,"failed_files":len(failed),
            "converted":done,"failures":failed,
            "note":"_prisma_migrations intentionally skipped; missing data files are not assumed empty; no DB import performed."}
    (OUT/"conversion_report.json").write_text(json.dumps(report,indent=2),encoding="utf-8")
    print("\nSUMMARY")
    print("Files:",len(files),"Converted:",len(done),"Rows:",total,"Failed:",len(failed))
    print("Output:",OUT)
    print("Database import: NOT PERFORMED")
    return 1 if failed else 0

if __name__=="__main__": raise SystemExit(main())

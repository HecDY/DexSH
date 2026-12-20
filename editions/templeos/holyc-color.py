#!/usr/bin/env python3
import re, sys
C = {
  "comment": "0;170;0",
  "string": "170;85;0",
  "preproc": "170;0;0",
  "number": "170;0;170",
  "type": "0;0;170",
  "keyword": "170;0;0",
  "const": "170;0;170",
  "func": "0;0;170",
}
pat = re.compile(
  r"(?P<comment>//.*|/\*.*?\*/)"
  r"|(?P<string>\"(?:\\.|[^\"\\])*\"|'(?:\\.|[^'\\])*')"
  r"|(?P<preproc>#\w+)"
  r"|(?P<number>\b0x[0-9A-Fa-f]+\b|\b\d+\b)"
  r"|(?P<type>\b(?:U0|I8|U8|I16|U16|I32|U32|I64|U64|F64|Bool|【entity-CDC¦canonical_name=CDC】|C[A-Z]\w*)\b)"
  r"|(?P<keyword>\b(?:class|for|if|else|while|do|switch|case|default|break|continue|return|sizeof|goto|static|extern|asm|try|catch|throw)\b)"
  r"|(?P<const>\b(?:[A-Z]{3,}|[A-Z]+_[A-Z0-9_]+)\b)"
  r"|(?P<func>\b[A-Za-z_]\w*(?=\s*\())"
)
def cor(m):
  return "\033[38;2;" + C[m.lastgroup] + "m" + m.group(0) + "\033[0m"
for n, linha in enumerate(open(sys.argv[1]), 1):
  print("\033[38;2;85;85;85m%3d\033[0m " % n + pat.sub(cor, linha.rstrip("\n")))

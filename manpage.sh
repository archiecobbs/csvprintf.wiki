#!/bin/sh

NCOLS="83"

cat << "xxEOFxx"
```
xxEOFxx

groff -r LL=${NCOLS}n -r LT=${NCOLS}n -Tlatin1 -man ../csvprintf/csvprintf.1 | sed -r -e 's/.\x08(.)/\1/g' -e 's/[[0-9]+m//g'

cat << "xxEOFxx"
```
xxEOFxx

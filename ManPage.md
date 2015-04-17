```
CSVPRINTF(1)                BSD General Commands Manual                CSVPRINTF(1)

[1mNAME[0m
     [1mcsvprintf [22m-- Simple CSV file parser for the UNIX command line

[1mSYNOPSIS[0m
     [1mcsvprintf [22m[[1m-i[22m] [[1m-q [4m[22mchar[24m] [[1m-s [4m[22mchar[24m] [[1m-f [4m[22mfile[24m] [4mformat[0m

     [1mcsvprintf [22m[[1m-i[22m] [[1m-q [4m[22mchar[24m] [[1m-s [4m[22mchar[24m] [[1m-f [4m[22mfile[24m] [[1m-e [4m[22menc[24m] [1m-x[0m

     [1mxml2csv [22m[[4mfile.xml[24m]

[1mDESCRIPTION[0m
     [1mcsvprintf [22mis a simple UNIX command line utility for parsing CSV files.

     [1mcsvprintf [22mworks like the printf(1) command line utility.  You supply a
     printf(1) format string on the command line and each record of the CSV file is
     formatted accordingly.  Each format specifier in the format string is required
     to start with a column accessor to specify which CSV column to use.

     The column accessor is a sequence of decimal digits followed by the ``$''
     character (the same accessor format supported by printf(1)).  So for example,
     ``%3$d'' would format the third CSV column as a decimal value.  In addition,
     the ``%0$d'' specifier will print the number of columns in the record.

     Under the hood, [1mcsvprintf [22minvokes the printf(1) executable on each CSV row it
     parses.

     [1mcsvprintf [22mcan also convert CSV files into XML documents.  The [1mxml2csv [22mcommand
     converts XML documents so generated back into CSV files.

[1mOPTIONS[0m
     [1m-e      [22mSpecify input character encoding.  By default, ISO-8859-1 is assumed.
             This option only affects XML mode.

     [1m-f      [22mRead CSV input from the specified file.  By default (or if ``-'' is
             specified), [1mcsvprintf [22mreads from standard input.

     [1m-i      [22mIgnore the very first CSV record in the input (typically contains col-
             umn names).

     [1m-q      [22mSpecify an alternate CSV column quote character.  The usual backslash
             escape sequences are accepted.  The default quote character is double
             quote.

     [1m-s      [22mSpecify an alternate CSV column separator character.  The usual back-
             slash escape sequences are accepted.  The default separator character
             is comma.

     [1m-h      [22mOutput usage message and exit.

     [1m-v      [22mOutput version information and exit.

     [1m-x      [22mConvert the CSV input into an XML document.  If the input character
             encoding is other than ISO-8859-1, specify using the [1m-e [22mflag.

[1mCSV FORMAT[0m
     [1mcsvprintf [22mparses according to the format described by ``The Comma Separated
     Value (CSV) File Format'' (see below).  In particular, quote characters must
     be escaped with an extra quote and whitespace surrounding column values is
     ignored.

[1mEXIT STATUS[0m
     [1mcsvprintf [22mwill exit with a status 1 if invalid CSV input is detected.  Other-
     wise, if an invocation of printf(1) fails, processing stops and that exit
     value is returned.

[1mFILES[0m
     /usr/share/csvprintf/csv.xsl
             XSL transform that converts XML back into CSV format.

[1mSEE ALSO[0m
     printf(1), printf(3).

     [4mcsvprintf:[24m [4mSimple[24m [4mCSV[24m [4mfile[24m [4mparser[24m [4mfor[24m [4mthe[24m [4mUNIX[24m [4mcommand[24m [4mline[24m,
     http://csvprintf.googlecode.com/.

     [4mThe[24m [4mComma[24m [4mSeparated[24m [4mValue[24m [4m(CSV)[24m [4mFile[24m [4mFormat[24m,
     http://www.creativyst.com/Doc/Articles/CSV/CSV01.htm.

[1mAUTHOR[0m
     Archie L. Cobbs <archie@dellroad.org>

BSD                              November 30, 2010                              BSD
```

```
CSVPRINTF(1)                BSD General Commands Manual                CSVPRINTF(1)

NAME
     csvprintf -- CSV file parser

SYNOPSIS
     csvprintf [-i] [-q char] [-s char] [-f file] format

     csvprintf -x [-i] [-q char] [-s char] [-f file] [-e enc]

     csvprintf -X [-q char] [-s char] [-f file] [-e enc]

     xml2csv [file.xml]

DESCRIPTION
     csvprintf is a simple UNIX command line utility for parsing CSV files.

     csvprintf works like the printf(1) command line utility: you supply a
     printf(1) format string on the command line, and each row of the CSV file is
     split into arguments and formatted accordingly.  The format specifiers in the
     format string contain numeric or symbolic column accessors to specify which
     CSV column to format.

     A numeric column accessor is a sequence of decimal digits followed by the $
     character (the same accessor format supported by printf(1)).  So for example,
     "%3$d" would format the third CSV column as a decimal value.  In addition, the
     "%0$d" specifier will print the number of columns in the record.

     When the -i flag is given, the first row is assumed to contain column names
     and is not output.  This allows symbolic, instead of numeric, column accessors
     to be used.  A symbolic column accessor is the column name enclosed in curly
     braces.

     For example, if the first row is FirstName,Lastname,IdNum then the format
     string "%{IdNum}04d: %{LastName}s, %{FirstName}s" would be equivalent to the
     format string "%3$04d: %2$s, %1$s".

     Specifying a column name that does not appear in the first row generates an
     error, so the use of symbolic column accessors adds an extra consistency
     check.

     csvprintf can also convert CSV files into XML documents.  The xml2csv command
     converts XML documents so generated back into CSV files.

OPTIONS
     -e      Specify input character encoding.  By default, ISO-8859-1 is assumed.
             This option only affects XML mode.

     -f      Read CSV input from the specified file.

             By default (or if ``-'' is specified), csvprintf reads from standard
             input.

     -i      Assume the first CSV record contains column names.  Enable symbolic
             column accessors and omit that first record from the output.

     -q      Specify an alternate CSV column quote character.  The usual backslash
             escape sequences are accepted.  The default quote character is double
             quote.

     -s      Specify an alternate CSV column separator character.  The usual back-
             slash escape sequences are accepted.  The default separator character
             is comma.

     -h      Output usage message and exit.

     -v      Output version information and exit.

     -x      Convert the CSV input into an XML document.  If the input character
             encoding is other than ISO-8859-1, specify using the -e flag.

     -X      Same as -x, but it also causes the values in the first row to be used
             as the XML tag names for the corresponding columns.

             This flag implies -i.

CSV FORMAT
     csvprintf parses according to the format described by ``The Comma Separated
     Value (CSV) File Format'' (see below).  In particular, quote characters must
     be escaped with an extra quote and whitespace surrounding column values is
     ignored.

EXIT STATUS
     csvprintf will exit with a status 1 if invalid CSV input is detected.  Other-
     wise, if an invocation of printf(1) fails, processing stops and that exit
     value is returned.

FILES
     /usr/share/csvprintf/csv.xsl
             XSL transform that converts XML back into CSV format.

BUGS
     Under the hood, csvprintf invokes the printf(1) executable on each CSV row it
     parses, which makes it relatively slow.

SEE ALSO
     printf(1), printf(3).

     csvprintf: Simple CSV file parser for the UNIX command line,
     https://github.com/archiecobbs/csvprintf.

     The Comma Separated Value (CSV) File Format,
     http://www.creativyst.com/Doc/Articles/CSV/CSV01.htm.

AUTHOR
     Archie L. Cobbs <archie.cobbs@gmail.com>

BSD                              November 30, 2010                              BSD
```

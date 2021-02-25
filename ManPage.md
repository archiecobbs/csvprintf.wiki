```

CSVPRINTF(1)                BSD General Commands Manual                CSVPRINTF(1)

NNAAMMEE
     ccssvvpprriinnttff -- CSV file parser

SSYYNNOOPPSSIISS
     ccssvvpprriinnttff [--ii] [--qq _c_h_a_r] [--ss _c_h_a_r] [--ff _f_i_l_e] _f_o_r_m_a_t

     ccssvvpprriinnttff --xx [--ii] [--qq _c_h_a_r] [--ss _c_h_a_r] [--ff _f_i_l_e] [--ee _e_n_c]

     ccssvvpprriinnttff --XX [--qq _c_h_a_r] [--ss _c_h_a_r] [--ff _f_i_l_e] [--ee _e_n_c]

     xxmmll22ccssvv [_f_i_l_e_._x_m_l]

DDEESSCCRRIIPPTTIIOONN
     ccssvvpprriinnttff is a simple UNIX command line utility for parsing CSV files.

     ccssvvpprriinnttff works like the printf(1) command line utility: you supply a
     printf(1) format string on the command line, and each row of the CSV file is
     split into arguments and formatted accordingly.  The format specifiers in the
     format string contain numeric or symbolic column accessors to specify which
     CSV column to format.

     A numeric column accessor is a sequence of decimal digits followed by the _$
     character (the same accessor format supported by printf(1)).  So for example,
     _"_%_3_$_d_" would format the third CSV column as a decimal value.  In addition, the
     _"_%_0_$_d_" specifier will print the number of columns in the record.

     When the --ii flag is given, the first row is assumed to contain column names
     and is not output.  This allows symbolic, instead of numeric, column accessors
     to be used.  A symbolic column accessor is the column name enclosed in curly
     braces.

     For example, if the first row is _F_i_r_s_t_N_a_m_e_,_L_a_s_t_n_a_m_e_,_I_d_N_u_m then the format
     string _"_%_{_I_d_N_u_m_}_0_4_d_: _%_{_L_a_s_t_N_a_m_e_}_s_, _%_{_F_i_r_s_t_N_a_m_e_}_s_" would be equivalent to the
     format string _"_%_3_$_0_4_d_: _%_2_$_s_, _%_1_$_s_".

     Specifying a column name that does not appear in the first row generates an
     error, so the use of symbolic column accessors adds an extra consistency
     check.

     ccssvvpprriinnttff can also convert CSV files into XML documents.  The xxmmll22ccssvv command
     converts XML documents so generated back into CSV files.

OOPPTTIIOONNSS
     --ee      Specify input character encoding.  By default, ISO-8859-1 is assumed.
             This option only affects XML mode.

     --ff      Read CSV input from the specified file.

             By default (or if ``-'' is specified), ccssvvpprriinnttff reads from standard
             input.

     --ii      Assume the first CSV record contains column names.  Enable symbolic
             column accessors and omit that first record from the output.

     --qq      Specify an alternate CSV column quote character.  The usual backslash
             escape sequences are accepted.  The default quote character is double
             quote.

     --ss      Specify an alternate CSV column separator character.  The usual back-
             slash escape sequences are accepted.  The default separator character
             is comma.

     --hh      Output usage message and exit.

     --vv      Output version information and exit.

     --xx      Convert the CSV input into an XML document.  If the input character
             encoding is other than ISO-8859-1, specify using the --ee flag.

     --XX      Same as --xx, but it also causes the values in the first row to be used
             as the XML tag names for the corresponding columns.

             This flag implies --ii.

CCSSVV FFOORRMMAATT
     ccssvvpprriinnttff parses according to the format described by ``The Comma Separated
     Value (CSV) File Format'' (see below).  In particular, quote characters must
     be escaped with an extra quote and whitespace surrounding column values is
     ignored.

EEXXIITT SSTTAATTUUSS
     ccssvvpprriinnttff will exit with a status 1 if invalid CSV input is detected.  Other-
     wise, if an invocation of printf(1) fails, processing stops and that exit
     value is returned.

FFIILLEESS
     /usr/share/csvprintf/csv.xsl
             XSL transform that converts XML back into CSV format.

BBUUGGSS
     Under the hood, ccssvvpprriinnttff invokes the printf(1) executable on each CSV row it
     parses, which makes it relatively slow.

SSEEEE AALLSSOO
     printf(1), printf(3).

     _c_s_v_p_r_i_n_t_f_: _S_i_m_p_l_e _C_S_V _f_i_l_e _p_a_r_s_e_r _f_o_r _t_h_e _U_N_I_X _c_o_m_m_a_n_d _l_i_n_e,
     https://github.com/archiecobbs/csvprintf.

     _T_h_e _C_o_m_m_a _S_e_p_a_r_a_t_e_d _V_a_l_u_e _(_C_S_V_) _F_i_l_e _F_o_r_m_a_t,
     http://www.creativyst.com/Doc/Articles/CSV/CSV01.htm.

AAUUTTHHOORR
     Archie L. Cobbs <archie.cobbs@gmail.com>

BSD                              November 30, 2010                              BSD
```

%{
#include "y.tab.h"
#include <stdio.h>
#include <stdlib.h>
%}

%%
[ \t]            ;
[0-9]+           { yylval.num = atoi(yytext); return NUMBER; }
[a-zA-Z]         { yylval.var = yytext[0]; return VARIABLE; }
"+"              return '+';
"-"              return '-';
"*"              return '*';
"/"              return '/';
"="              return '=';
"("              return '(';
")"              return ')';
\n               return '\n';
.                { printf("Unknown character: %s\n", yytext); }
%%

int yywrap() { return 1; }


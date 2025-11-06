%{
#include "y.tab.h"
#include <stdlib.h>
#include <string.h>
%}

%%
[ \t\n]+                ;   /* ignore whitespace */

[0-9]+                  { yylval.num = atoi(yytext); return NUMBER; }

[a-zA-Z][a-zA-Z0-9]*    { yylval.name = strdup(yytext); return ID; }

[\+\-\*/\(\)]           { return yytext[0]; }

.                       { printf("Invalid character: %s\n", yytext); }

%%

int yywrap() { return 1; }


%{
#include <stdio.h>
#include <stdlib.h>

void convert_to_hex(char *yytext);
%}

%%
[0-9]+     { convert_to_hex(yytext); }
[ \t\n]    ;   // Ignore whitespace
.          { printf("Invalid input: %s\n", yytext); }
%%

void convert_to_hex(char *yytext) {
    int num = atoi(yytext);
    printf("Decimal: %s\tHexadecimal: %X\n", yytext, num);
}

int main(int argc, char **argv) {
    if (argc > 1) {
        FILE *fp = fopen(argv[1], "r");
        if (!fp) {
            perror("File open failed");
            return 1;
        }
        yyin = fp;
    }
    yylex();
    return 0;
}


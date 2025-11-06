%{
#include <stdio.h>
#include <stdlib.h>

int yylex();
void yyerror(const char *s);
int vars[26]; // For variables a-z
%}

%union {
    int num;
    char var;
}

%token <num> NUMBER
%token <var> VARIABLE

%type <num> expr

%left '+' '-'
%left '*' '/'
%right UMINUS

%%

input:
    /* empty */
    | input line
    ;

line:
    '\n'
    | expr '\n'      { printf("= %d\n", $1); }
    | VARIABLE '=' expr '\n' {
                            vars[$1 - 'a'] = $3;
                            printf("%c = %d\n", $1, $3);
                        }
    | error '\n'     { yyerrok; printf("Syntax error recovered.\n"); }
    ;

expr:
    NUMBER
    | VARIABLE       { $$ = vars[$1 - 'a']; }
    | expr '+' expr  { $$ = $1 + $3; }
    | expr '-' expr  { $$ = $1 - $3; }
    | expr '*' expr  { $$ = $1 * $3; }
    | expr '/' expr  {
                        if ($3 == 0) {
                            yyerror("Division by zero");
                            $$ = 0;
                        } else {
                            $$ = $1 / $3;
                        }
                     }
    | '-' expr %prec UMINUS  { $$ = -$2; }
    | '(' expr ')'           { $$ = $2; }
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Error: %s\n", s);
}

int main() {
    printf("Welcome to the Desk Calculator. Type expressions:\n");
    return yyparse();
}


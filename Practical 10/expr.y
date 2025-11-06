%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int tempCount = 0;
char* newTemp() {
    char *temp = malloc(10);
    sprintf(temp, "t%d", tempCount++);
    return temp;
}
int yylex();
void yyerror(const char *s) { printf("Error: %s\n", s); }
%}
/* --- semantic value types --- */
%union {
    Node node;
    int num;
    char *name;
}
/* --- token declarations --- */
%token <num> NUMBER
%token <name> ID
%type <node> expr term factor stmt

%%

stmt:
    expr {
        printf("\nGenerated Intermediate Code:\n%s", $1.code);
    }
    ;

expr:
    expr '+' term {
        char *t = newTemp();
        snprintf($$.code, sizeof($$.code), "%s%s%s = %s + %s\n",
                 $1.code, $3.code, t, $1.addr, $3.addr);
        strcpy($$.addr, t);
    }
  | expr '-' term {
        char *t = newTemp();
        snprintf($$.code, sizeof($$.code), "%s%s%s = %s - %s\n",
                 $1.code, $3.code, t, $1.addr, $3.addr);
        strcpy($$.addr, t);
    }
  | term {
        strcpy($$.code, $1.code);
        strcpy($$.addr, $1.addr);
    }
  ;

term:
    term '*' factor {
        char *t = newTemp();
        snprintf($$.code, sizeof($$.code), "%s%s%s = %s * %s\n",
                 $1.code, $3.code, t, $1.addr, $3.addr);
        strcpy($$.addr, t);
    }
  | term '/' factor {
        char *t = newTemp();
        snprintf($$.code, sizeof($$.code), "%s%s%s = %s / %s\n",
                 $1.code, $3.code, t, $1.addr, $3.addr);
        strcpy($$.addr, t);
    }
  | factor {
        strcpy($$.code, $1.code);
        strcpy($$.addr, $1.addr);
    }
  ;

factor:
    '(' expr ')' {
        strcpy($$.code, $2.code);
        strcpy($$.addr, $2.addr);
    }
  | ID {
        strcpy($$.code, "");
        strcpy($$.addr, $1);
    }
  | NUMBER {
        char buf[10];
        sprintf(buf, "%d", $1);
        strcpy($$.code, "");
        strcpy($$.addr, buf);
    }
  ;

%%

int main() {
    printf("Enter an arithmetic expression:\n");
    yyparse();
    return 0;
}


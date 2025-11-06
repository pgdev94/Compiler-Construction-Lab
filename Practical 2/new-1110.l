%{
#include <stdio.h>
#include <string.h>

int comment_count = 0;
int keyword_count = 0;
int identifier_count = 0;
int word_count = 0;
int line_count = 0;
int space_count = 0;

// Simple keyword checker
int is_keyword(char* word) {
    char keywords[][10] = {
        "int", "float", "char", "double", "void", "if", "else", "for", 
        "while", "do", "return", "break", "continue", "switch", "case", "default"
    };
    
    for (int i = 0; i < 16; i++) {
        if (strcmp(word, keywords[i]) == 0) {
            return 1;
        }
    }
    return 0;
}
%}

%%
"//".*                      { comment_count++; }
"/*"([^*]|[*]+[^*/])*[*]+"/"  { comment_count++; }

[0-9]+                      { word_count++; }

[a-zA-Z_][a-zA-Z0-9_]*      { 
                                if (is_keyword(yytext)) {
                                    keyword_count++;
                                } else {
                                    identifier_count++;
                                }
                                word_count++;
                            }

[ \t]+                      { space_count += yyleng; }

\n                          { line_count++; }

.                           { /* ignore */ }

%%

int yywrap() {
    return 1;
}

int main(int argc, char *argv[]) {
    if (argc == 2) {
        FILE *file = fopen(argv[1], "r");
        if (file) {
            yyin = file;
        } else {
            printf("Cannot open file: %s\n", argv[1]);
            return 1;
        }
    }
    
    yylex();
    
    printf("Comments:    %d\n", comment_count);
    printf("Keywords:    %d\n", keyword_count);
    printf("Identifiers: %d\n", identifier_count);
    printf("Words:       %d\n", word_count);
    printf("Lines:       %d\n", line_count);
    printf("Spaces:      %d\n", space_count);
    
    return 0;
}

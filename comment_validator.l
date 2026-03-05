%{
#include<stdio.h>
extern FILE *yyin;
int is_comment = 0;
%}

%%

"/*"([^*]|\*+[^/])*"*"+"/"    { is_comment = 1; printf("\n%s is a MULTI-LINE COMMENT\n", yytext); }
"//".*\n                      { is_comment = 1; printf("\n%s is a SINGLE-LINE COMMENT\n", yytext); }
.|\n                          { is_comment = 0; printf("\n%s is NOT a COMMENT\n", yytext); }

%%

int yywrap() {
    return 1;
}

int main() {
    printf("Enter text to check (Ctrl+Z then Enter to end):\n");
    yylex();
    return 0;
}
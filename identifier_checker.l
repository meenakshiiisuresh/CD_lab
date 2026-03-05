%{
#include<stdio.h>
extern FILE *yyin;
%}

%%

[a-zA-Z_][a-zA-Z0-9_]*    { printf("\n%s is IDENTIFIER", yytext); }
[ \t\n]+                  { }
.+                        { printf("\n%s is NOT AN IDENTIFIER", yytext); }

%%

int yywrap() {
    return 1;
}

int main() {
    printf("Enter text (Ctrl+Z then Enter to end):\n");
    yylex();
    printf("\n");
    return 0;
}
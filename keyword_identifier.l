%{
#include<stdio.h>
#include<string.h>
extern FILE *yyin;
%}

%%

"int"|"float"|"char"|"double"|"void"|"return"|"if"|"else"|"while"|"for"|"do"|"switch"|"case"|"break"|"continue"    { printf("%s -> KEYWORD\n", yytext); }
[a-zA-Z_][a-zA-Z0-9_]*    { printf("%s -> IDENTIFIER\n", yytext); }
[0-9]+                    { printf("%s -> NUMBER\n", yytext); }
[ \t\n]+                  { }
.                         { printf("%s -> SPECIAL SYMBOL\n", yytext); }

%%

int yywrap() { return 1; }

int main() {
    yyin = fopen("test_keyword.txt", "r");
    if(!yyin) {
        printf("Error: Cannot open test_keyword.txt\n");
        return 1;
    }
    printf("=== Keywords and Identifiers ===\n\n");
    yylex();
    fclose(yyin);
    return 0;
}
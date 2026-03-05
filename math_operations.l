%{
#include<stdio.h>
extern FILE *yyin;
%}

%%

[0-9]+          { printf("%s -> NUMBER\n", yytext); }
"+"             { printf("%s -> ADDITION OPERATOR\n", yytext); }
"-"             { printf("%s -> SUBTRACTION OPERATOR\n", yytext); }
"*"             { printf("%s -> MULTIPLICATION OPERATOR\n", yytext); }
"/"             { printf("%s -> DIVISION OPERATOR\n", yytext); }
"%"             { printf("%s -> MODULUS OPERATOR\n", yytext); }
"="             { printf("%s -> ASSIGNMENT OPERATOR\n", yytext); }
[ \t\n]+        { }
.               { printf("%s -> OTHER SYMBOL\n", yytext); }

%%

int yywrap() { return 1; }

int main() {
    yyin = fopen("test_math.txt", "r");
    if(!yyin) {
        printf("Error: Cannot open test_math.txt\n");
        return 1;
    }
    printf("=== Mathematical Operations ===\n\n");
    yylex();
    fclose(yyin);
    return 0;
}
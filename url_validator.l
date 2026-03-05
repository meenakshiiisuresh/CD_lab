%{
#include<stdio.h>
extern FILE *yyin;
%}

%%

"https?://"[a-zA-Z0-9.]+".com"    { printf("%s -> VALID URL\n", yytext); }
"https?://"[a-zA-Z0-9.]+".org"    { printf("%s -> VALID URL\n", yytext); }
"https?://"[a-zA-Z0-9.]+".in"     { printf("%s -> VALID URL\n", yytext); }
"www."[a-zA-Z0-9.]+".com"         { printf("%s -> VALID URL\n", yytext); }
"www."[a-zA-Z0-9.]+".org"         { printf("%s -> VALID URL\n", yytext); }
.|\n                              { printf("%s -> INVALID URL\n", yytext); }

%%

int yywrap() { return 1; }

int main() {
    yyin = fopen("test_url.txt", "r");
    if(!yyin) {
        printf("Error: Cannot open test_url.txt\n");
        return 1;
    }
    printf("=== URL Validation ===\n\n");
    yylex();
    fclose(yyin);
    return 0;
}
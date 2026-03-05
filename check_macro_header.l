%{
#include<stdio.h>
extern FILE *yyin;
%}

%%

"#include"[ \t]*"<"[^>]*">"    { printf("%s -> HEADER FILE\n", yytext); }
"#include"[ \t]*"\""[^"]*"\""  { printf("%s -> HEADER FILE\n", yytext); }
"#define"[ \t]+[A-Za-z_][A-Za-z0-9_]*  { printf("%s -> MACRO\n", yytext); }
"#"                            { printf("%s -> PREPROCESSOR DIRECTIVE\n", yytext); }
[ \t]+                         { }
.|\n                           { }

%%

int yywrap() { return 1; }

int main() {
    yyin = fopen("test_macro.txt", "r");
    if(!yyin) {
        printf("Error: Cannot open test_macro.txt\n");
        return 1;
    }
    printf("=== Macros and Header Files ===\n\n");
    yylex();
    fclose(yyin);
    return 0;
}
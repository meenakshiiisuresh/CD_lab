%{
#include<stdio.h>
extern FILE *yyin;
int valid = 0;
%}

%%

[0-3][0-9]"-"[0-1][0-9]"-"[1-2][0-9]{3}    { valid = 1; printf("%s -> VALID DOB (DD-MM-YYYY)\n", yytext); }
[0-3][0-9]"/"[0-1][0-9]"/"[1-2][0-9]{3}    { valid = 1; printf("%s -> VALID DOB (DD/MM/YYYY)\n", yytext); }
.|\n                                       { if(!valid) printf("%s -> INVALID DOB\n", yytext); }

%%

int yywrap() { return 1; }

int main() {
    yyin = fopen("test_dob.txt", "r");
    if(!yyin) {
        printf("Error: Cannot open test_dob.txt\n");
        return 1;
    }
    printf("=== DOB Validation ===\n\n");
    yylex();
    fclose(yyin);
    return 0;
}
%{
#include<stdio.h>
extern FILE *yyin, *yyout;
%}

%%

"<"[^">]*">"      { fprintf(yyout, "%s\n", yytext); }
.|\n              { }

%%

int yywrap() {
    return 1;
}

int main() {
    yyin = fopen("input_sample.html", "r");
    if(!yyin) {
        printf("Error: Cannot open input_sample.html\n");
        return 1;
    }
    
    yyout = fopen("tags_output.txt", "w");
    if(!yyout) {
        printf("Error: Cannot create tags_output.txt\n");
        fclose(yyin);
        return 1;
    }
    
    yylex();
    
    fclose(yyin);
    fclose(yyout);
    
    printf("HTML tags extracted to tags_output.txt\n");
    return 0;
}
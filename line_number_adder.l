%{
#include<stdio.h>
extern FILE *yyin, *yyout;
int line_num = 1;
%}

%%

\n        { fprintf(yyout, "\n"); line_num++; }
.         { fprintf(yyout, "%3d %s", line_num, yytext); }

%%

int yywrap() {
    return 1;
}

int main() {
    yyin = fopen("input_file.txt", "r");
    if(!yyin) {
        printf("Error: Cannot open input_file.txt\n");
        return 1;
    }
    
    yyout = fopen("output_numbered.txt", "w");
    if(!yyout) {
        printf("Error: Cannot create output_numbered.txt\n");
        fclose(yyin);
        return 1;
    }
    
    yylex();
    
    fclose(yyin);
    fclose(yyout);
    
    printf("✓ Line numbers added to output_numbered.txt\n");
    return 0;
}

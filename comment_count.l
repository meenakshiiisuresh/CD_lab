%{
#include<stdio.h>
extern FILE *yyin;
int nc = 0;
%}

%%

"/*"([^*]|\*+[^/])*"*"+"/"    { nc++; }
"//".*\n                      { nc++; }
.                             { }
\n                            { }

%%

int yywrap() { 
    return 1; 
}

int main(int argc, char* argv[]) {
    if(argc < 2) {
        printf("Usage: %s <filename>\n", argv[0]);
        return 1;
    }
    yyin = fopen(argv[1], "r");
    if(!yyin) {
        printf("Error opening file\n");
        return 1;
    }
    yylex();
    printf("The number of comment lines = %d\n", nc);
    return 0;
}
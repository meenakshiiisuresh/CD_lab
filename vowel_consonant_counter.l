%{
#include<stdio.h>
extern FILE *yyin;
int vowels = 0, consonants = 0;
%}

%%

[aAeEiIoOuU]     { vowels++; }
[b-df-hj-np-tv-zB-DF-HJ-NP-TV-Z]    { consonants++; }
[ \t\n]+         { }
.                { }

%%

int yywrap() {
    return 1;
}

int main() {
    printf("Enter text (Ctrl+Z then Enter to end):\n");
    yylex();
    
    printf("\n=== RESULT ===\n");
    printf("Vowels: %d\n", vowels);
    printf("Consonants: %d\n", consonants);
    
    return 0;
}
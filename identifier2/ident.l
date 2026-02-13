digit [0-9]
letter [A-Za-z]
%{
    int count;
%}
%%
{letter}({letter}|{digit})*       count++;
%%

int main(void){
    yylex();
    printf("number of identifier = %d\n",count);

    return 0;
}


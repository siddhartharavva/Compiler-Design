%{
       int nchar , nvow,ncons;
%}
%% 
[A|E|I|O|U|a|e|i|o|u] {nvow++;}
[^A|E|I|O|U|a|e|i|o|u] {ncons++,nchar +=yyleng;}
%%
int main(){
    yyin = fopen("abc.txt","r");
    yyout = fopen("def.txt","w");
    yylex();
    fprintf(yyout,"%d \t %d \n" , nvow , ncons);
    fclose(yyin);
    fclose(yyout);
}
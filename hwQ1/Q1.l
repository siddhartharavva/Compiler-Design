%{
       int nchar , nword,nline;
%}
%% 
\n {nline++;}
[^ \t\n]+ {nword++,nchar +=yyleng;}
%%
int main(){
    yyin = fopen("abc.txt","r");
    yyout = fopen("def.txt","w");
    yylex();
    fprintf(yyout,"%d \t %d \n" , nword , nline);
    fclose(yyin);
    fclose(yyout);
}
%{
       int nchar , nword,nline;
%}
%% 
\n {nline++;nchar++;}
[^ \t\n]+ {nword++,nchar +=yyleng;}
. {nchar++;}
%%
int main(){
    yyin = fopen("abc.txt","r");
    yyout = fopen("def.txt","w");
    yylex();
    fprintf(yyout,"%d \t %d \t %d \n",nchar , nword , nline);
    fclose(yyin);
    fclose(yyout);
}
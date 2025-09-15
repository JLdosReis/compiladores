identificador 	[a-zA-Z]{[a-zA-Z0-9])*
numero		[0-9]+
espaco		[ \t]+
novalinha	[\n]
%{
	int nLin = 1;
%}
%%

programa	printf("%11s:_palavra_reservada\n", yytext);
inicio		printf("%11s:_palavra_reservada\n", yytext);
fimprograma	printf("%11s:_palavra_reservada\n", yytext);

leia		printf("%11s:_palavra_reservada\n", yytext);
escreva		printf("%11s:_palavra_reservada\n", yytext);

se		printf("%11s:_palavra_reservada\n", yytext);
entao		printf("%11s:_palavra_reservada\n", yytext);
senao		printf("%11s:_palavra_reservada\n", yytext);
fimse		printf("%11s:_palavra_reservada\n", yytext);

enquanto	printf("%11s:_palavra_reservada\n", yytext);
faca		printf("%11s:_palavra_reservada\n", yytext);
fimenquanto	printf("%11s:_palavra_reservada\n", yytext);

"+"		printf("%11s:_operador_aritmetico_soma\n", yytext);
"-"		printf("%11s:_operador_aritmetico_subtracao\n", yytext);
"*"		printf("%11s:_operador_aritmetico_multiplicacao\n", yytext);
"div"		printf("%11s:_operador_aritmetico_divisao\n", yytext);

">"		printf("%11s:_operador_relacional_maior\n", yytext);
"<"		printf("%11s:_operador_relacional_menor\n", yytext);
"="		printf("%11s:_operador_relacional_igual\n", yytext);

e		printf("%11s:_operador_logico_conjuncao\n", yytext);
ou		printf("%11s:_operador_logico_disjuncao\n", yytext);
nao		printf("%11s:_operador_logico_negacao\n", yytext);

"<-"		printf("%11s:_operador_de_atribuicao\n", yytext);
"("		printf("%11s:_simbolo_abre_parenteses\n", yytext);
")"		printf("%11s:_operador_fecha_parenteses\n", yytext);

inteiro		printf("%11s:_palavra_reservada\n", yytext);
logico		printf("%11s:_palavra_reservada\n", yytext);
V		printf("%11s:_constante_logica_de_verdade\n", yytext);
F		printf("%11s:_constante_logica_de_falsidade\n", yytext);

{identificador}	printf("%11s:_identificador\n", yytext);
{numero}	printf("%11s:_numero\n", yytext);
{espaco}	/* nao faz nada */
{novalinha}	++nLin;
.		printf("%11s:_ERRO_-_SIMBOLO_NAO_RECONHECIDO!\n", yytext);

%%

int yywrap(void) {return 1; }

int main (void) {
	yylex();
	printf("%d linhas compiladas\n", nLin);
	return 0;
}

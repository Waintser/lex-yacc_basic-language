%{
#include <stdio.h>
#include <stdlib.h>

void yyerror(char *s);
int yylex();
%}

/* Token Tanimlari */
%token BASLA BITIR EGER DEGILSE LOOP VE_OP VEYA_OP ARTTIR
%token ESIT_MI ESIT_DEGIL
%token ID SAYI FLOAT_DEGER KARAKTER
%token TYPE_NUM TYPE_DECI TYPE_LETT
%token KIR

/* Öncelik Kurallari */
%left VEYA_OP
%left VE_OP
%left ESIT_MI ESIT_DEGIL  /* Eşitlik kontrolleri */
%left '<' '>'
%left '+' '-'
%left '*' '/'

%%

program:
    BASLA '[' statements ']' BITIR { printf("OK: Syntax dogru!\n"); }
    ;

statements:
    /* boş */
    | statements statement
    ;

statement:
    declaration ';'
    | assignment ';'
    | conditional
    | loop_stm
    | increment ';'
    | break_stm ';'
    ;

/* Yeni Değişken Tanimlama Kurallari */
declaration:
    type ID
    | type ID '=' expression
    | type ID '=' char_expression
    ;

/* Hangi tipler var? */
type:
    TYPE_NUM    /* num */
    | TYPE_DECI /* deci */
    | TYPE_LETT /* lett */
    ;

assignment:
    ID '=' expression
    | ID '=' char_expression
    ;

increment:
    ID ARTTIR
    ;

break_stm:
    KIR
    ;
/* IF ve ELSE Yapisi */
conditional:
    EGER '(' expression ')' '[' statements ']'
    | EGER '(' expression ')' '[' statements ']' DEGILSE '[' statements ']'
    ;

loop_stm:
    LOOP '(' loop_init ';' increment ')' '{' statements '}'
    ;

loop_init:
    type ID '=' expression
    | ID '=' expression
    ;

expression:
    SAYI
    | FLOAT_DEGER              /* 3.14 gibi sayilar ifade olabilir */
    | ID
    | expression '+' expression
    | expression '-' expression
    | expression '*' expression
    | expression '/' expression
    | expression '<' expression
    | expression '>' expression
    | expression ESIT_MI expression    /* x =_ 5 */
    | expression ESIT_DEGIL expression /* x !=_ 5 */
    | expression VE_OP expression
    | expression VEYA_OP expression
    | '(' expression ')'
    ;

char_expression:
    KARAKTER
    ;

%%

int main() {
    yyparse();
    return 0;
}

void yyerror(char *s) {
    fprintf(stderr, "HATA: Syntax error!\n");
}
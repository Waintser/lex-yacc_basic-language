%{
#include <stdio.h>
#include <string.h>
#include "mpl.tab.h"
%}

%%

"P_start"      { return BASLA; }
"P_end"        { return BITIR; }

"num"          { return TYPE_NUM; }   /* int yerine num */
"deci"         { return TYPE_DECI; }  /* float yerine deci */
"lett"         { return TYPE_LETT; }  /* char yerine lett */

"if_"          { return EGER; }       /* if_ */
"else_"        { return DEGILSE; }    /* else_ */
"loop"         { return LOOP; }

"and_"         { return VE_OP; }
"or_"          { return VEYA_OP; }
"=_"           { return ESIT_MI; }    /* Eşitlik kontrolü (== yerine =_) */
"!=_"          { return ESIT_DEGIL; } /* Eşit değildir (!= yerine !=_) */
"++"           { return ARTTIR; }
"return_l"     { return KIR; }  /* return_l kelimesini KIR token'ı olarak döndür */

[a-zA-Z][a-zA-Z0-9]* { return ID; }

[0-9]+\.[0-9]+       { return FLOAT_DEGER; } /* Ondalıklı sayı (örn: 3.14) */
[0-9]+               { return SAYI; }        /* Tamsayı */
\'[a-zA-Z0-9]\'      { return KARAKTER; }    /* Tek karakter (örn: 'A') */

[ \t\n\r]            ;  /* Windows ve Linux boşluklarını yut */

.                    { return yytext[0]; }

%%

int yywrap() { return 1; }
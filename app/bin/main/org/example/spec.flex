package org.example;

import java_cup.runtime.*;

%%

%cup

%line
%column

%eofval{
return new Symbol(sym.EOF);
%eofval}

%{
  private KWTable table;
%}

%init{
  this.table = new KWTable();
%init}

%{
  public Symbol getKeyword() {
      String text = yytext();
      int sym = this.table.find(text);

      return new Symbol(sym);
  }
%}

letter = [a-zA-Z]
digit = [0-9]
%%

[\t\n\r ] { ; }

"//".*$ { System.out.println("Komentar"); }

"{" { return new Symbol(sym.LEFTCRLBRAC); }
"}" { return new Symbol(sym.RIGHTCRLBRAC); }

":" { return new Symbol(sym.COLON); }
";" { return new Symbol(sym.SEMICOLON); }

"(" { return new Symbol(sym.LEFTPAR); }
")" { return new Symbol(sym.RIGHTPAR); }

"=>" { return new Symbol(sym.ARROW); }
"," { return new Symbol(sym.COMMA); }
"=" { return new Symbol(sym.ASSIGN); }


("0"|"0x")?{digit}+ {
  System.out.println("Int const " + yytext()); 
  Symbol token = new Symbol(sym.CONST);
  return token;
}

0\.{digit}+(E[+-]?{digit}+)? { 
  System.out.println("Float const "+ yytext()); 
  Symbol token = new Symbol(sym.CONST);
  return token;
}

\'{letter}\' {
  System.out.println("Char const "+ yytext()); 
  Symbol token = new Symbol(sym.CONST);
  return token;
}

{letter}({letter}|{digit})* { return getKeyword(); }

. { System.out.println("Error"); }

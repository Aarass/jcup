package org.example;

import java_cup.runtime.*;

%%

%cup

%line
%column

%eofval{
return new Symbol(sym.EOF, null, yyline, yycolumn);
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

      System.out.println(text + sym); 

      return new Symbol(sym, text, yyline, yycolumn);
  }
%}

letter = [a-zA-Z]
digit = [0-9]
%%

[\t\n\r ] { ; }

"//".*$ { System.out.println("Komentar"); }

"," { return new Symbol(sym.COMMA, yytext(), yyline, yycolumn); }
";" { return new Symbol(sym.SEMICOLON, yytext(), yyline, yycolumn); }
":=" { return new Symbol(sym.ASSIGN, yytext(), yyline, yycolumn); }
"+" { return new Symbol(sym.PLUS, yytext(), yyline, yycolumn); }
"-" { return new Symbol(sym.MINUS, yytext(), yyline, yycolumn); }
"[" { return new Symbol(sym.LEFTBRA, yytext(), yyline, yycolumn); }
"]" { return new Symbol(sym.RIGHTBRA, yytext(), yyline, yycolumn); }


("0"|"0x")?{digit}+ {
  System.out.println("Int const"+ yytext()); 
  Symbol token = new Symbol(sym.CONST, yytext(), yyline, yycolumn);
  // token.value = {
  //   tip: int,
  //   value: parse
  // }
  return token;
}

0\.{digit}+(E[+-]?{digit}+)? { 
  System.out.println("Float const"+ yytext()); 
  Symbol token = new Symbol(sym.CONST, yytext(), yyline, yycolumn);
  // token.value = {
  //   tip: float,
  //   value: parse
  // }
  return token;
}

"true"|"false" {
  System.out.println("Bool const"+ yytext()); 
  Symbol token = new Symbol(sym.CONST, yytext(), yyline, yycolumn);
  // token.value = {
  //   tip: bool,
  //   value: parse
  // }
  return token;
}

{letter}({letter}|{digit})* { return getKeyword(); }

. { System.out.println("Error"); }

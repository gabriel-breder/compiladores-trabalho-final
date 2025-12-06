package lexer;
import java_cup.runtime.*;
import parser.sym;

%%

%class CMinusFlex
%public
%cup
%line
%column
%unicode

%{
private Symbol symbol(int type) {
    return new Symbol(type, yyline, yycolumn);
}

private Symbol symbol(int type, Object value) {
    return new Symbol(type, yyline, yycolumn, value);
}
%}

ID          = [a-zA-Z_][a-zA-Z0-9_]*
NUM         = [0-9]+
COMMENT     = "/*"([^*]|\*+[^*/])*\*+"/"
white_space = [ \t\n\r]+

%%

"int"       { return symbol(sym.TYPE, "int"); }
"void"      { return symbol(sym.TYPE, "void"); }
"if"        { return symbol(sym.IF); }
"else"      { return symbol(sym.ELSE); }
"while"     { return symbol(sym.WHILE); }
"return"    { return symbol(sym.RETURN); }
{ID}        { return symbol(sym.ID, yytext()); }
{NUM}       { return symbol(sym.NUM, Integer.valueOf(yytext())); }
{COMMENT}   { /* ignora comentário */ }
"{"         { return symbol(sym.LEFT_BRACE); }
"}"         { return symbol(sym.RIGHT_BRACE); }
"("         { return symbol(sym.LEFT_PARENTESES); }
")"         { return symbol(sym.RIGHT_PARENTESES); }
"["         { return symbol(sym.LEFT_BRACKETS); }
"]"         { return symbol(sym.RIGHT_BRACKETS); }
";"         { return symbol(sym.SEMICOLON); }
","         { return symbol(sym.COMMA); }
"="         { return symbol(sym.ASSIGN); }
"=="        { return symbol(sym.EQUALS); }
"!="        { return symbol(sym.NOT_EQUALS); }
"<"         { return symbol(sym.LESS_THAN); }
"<="        { return symbol(sym.LESS_EQUAL); }
">"         { return symbol(sym.GREATER_THAN); }
">="        { return symbol(sym.GREATER_EQUAL); }
"+"         { return symbol(sym.PLUS); }
"-"         { return symbol(sym.MINUS); }
"*"         { return symbol(sym.MULT); }
"/"         { return symbol(sym.DIV); }
{white_space}   { /* ignora espaço em branco */ }
.           { throw new Error("Caractere ilegal <"+yytext()+">"); }
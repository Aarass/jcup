package org.example;

import java.io.FileReader;
import java_cup.runtime.*;

public class App {
  public static void main(String[] args) {
    try {
      FileReader file = new FileReader(args[0]);
      Scanner scanner = new Yylex(file);
      Parser parser = new Parser(scanner);

      Symbol syntax_tree = parser.parse();

      System.out.println(syntax_tree.value);

    } catch (Exception e) {
      e.printStackTrace();
    }
  }
}

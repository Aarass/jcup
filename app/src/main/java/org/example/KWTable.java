package org.example;

import java.util.Hashtable;

public class KWTable {

  private Hashtable<String, Integer> mTable;

  public KWTable() {
    // Inicijalizcaija hash tabele koja pamti kljucne reci
    mTable = new Hashtable<String, Integer>();
    mTable.put("main", Integer.valueOf(sym.MAIN));
    mTable.put("exit", Integer.valueOf(sym.EXIT));
    mTable.put("int", Integer.valueOf(sym.TYPE_INT));
    mTable.put("float", Integer.valueOf(sym.TYPE_FLOAT));
    mTable.put("bool", Integer.valueOf(sym.TYPE_BOOL));
    mTable.put("for", Integer.valueOf(sym.FOR));
    mTable.put("in", Integer.valueOf(sym.IN));
    mTable.put("apply", Integer.valueOf(sym.APPLY));
  }

  /**
   * Vraca ID kljucne reci
   */
  public int find(String keyword) {
    Integer symbol = mTable.get(keyword);
    if (symbol != null)
      return symbol.intValue();

    // Ako rec nije pronadjena u tabeli kljucnih reci radi se o identifikatoru
    return sym.ID;
  }

}

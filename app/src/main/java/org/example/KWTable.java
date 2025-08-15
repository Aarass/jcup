package org.example;

import java.util.Hashtable;

public class KWTable {

  private Hashtable<String, Integer> mTable;

  public KWTable() {
    // Inicijalizcaija hash tabele koja pamti kljucne reci
    mTable = new Hashtable<String, Integer>();
    mTable.put("program", Integer.valueOf(sym.PROGRAM));
    mTable.put("end", Integer.valueOf(sym.END));
    mTable.put("int", Integer.valueOf(sym.INT));
    mTable.put("float", Integer.valueOf(sym.FLOAT));
    mTable.put("char", Integer.valueOf(sym.CHAR));
  }

  public int find(String keyword) {
    Integer symbol = mTable.get(keyword);
    if (symbol != null)
      return symbol.intValue();

    return sym.ID;
  }

}

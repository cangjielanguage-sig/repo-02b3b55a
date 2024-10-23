main() {
    var str1 : String = "abc111edf"
    println("str1是否包含e字符？${str1.contains('e')}")
    println("str1是否包含ed字符串？${str1.contains("ed")}")
    println("str1是否以mm开头？${str1.startsWith("mm")}")
    println("str1是否以df结尾？${str1.endsWith("df")}")
    println("str1中包含1字符的数量？${str1.count('1')}")
    println("str1中包含ed子字符的数量？${str1.count("ed")}")
}

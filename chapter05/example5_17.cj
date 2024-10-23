main() {
    var str1 : String = "abcdefg"
    println(str1[0..4]) // 从第0索引裁剪到第4索引
    // println(str1[0..6:2]) // 裁剪第0、2、4个字符作为新的字符串  // 仓颉0.53.4版本将会进行运行时报错。
}

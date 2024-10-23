import std.format.*

main() {
    let cang: Rune = r'仓' // 仓 字符
    let jie: Rune = r'颉' // 颉 字符
    var arr_cang : Array<UInt8> = Array<UInt8>([0, 0, 0])
    var arr_jie : Array<UInt8> = Array<UInt8>([0, 0, 0])
    Rune.intoUtf8Array(cang, arr_cang, 0) // 将字符“仓”转换为整型数组
    Rune.intoUtf8Array(jie, arr_jie, 0) // 将字符“颉”转换为整型数组
    println("仓 : ${arr_cang}") // 输出“仓”字符Unicode 数值
    println("颉 : ${arr_jie}") // 输出“颉”字符Unicode 数值

    // let cang_int : UInt32 = ord(cang)// 将字符“仓”转换为整型 // 仓颉0.53.4版本不支持
    // let jie_int : UInt32 = ord(jie) // 将字符“颉”转换为整型 // 仓颉0.53.4版本不支持
    // println("仓 : " + cang_int.format("x")) // 输出“仓”字符Unicode 16进制数值
    // println("颉 : " + jie_int.format("x")) // 输出“颉”字符Unicode 16进制数值
}

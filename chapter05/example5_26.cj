main() {
    var intValue : Int64 = 300 // 整型
    var fltValue : Float64 = 20.4 // 浮点型
    var boolValue : Bool = false // 布尔型
    var charValue : Rune = 'a' // 字符型
    println("intValue: " + intValue.toString()) // 整型转字符串
    println("fltValue: " + fltValue.toString()) // 浮点型转字符串
    println("boolValue: " + boolValue.toString()) // 布尔型转字符串
    println("charValue: " + charValue.toString()) // 字符型转字符串
    println("intValue: ${intValue}") // 整型转字符串
    println("fltValue: ${fltValue}") // 浮点型转字符串
    println("boolValue: ${boolValue}") // 布尔型转字符串
    println("charValue: ${charValue}") // 字符型转字符串
}

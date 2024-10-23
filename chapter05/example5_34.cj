import std.convert.* // 导入convert库中的函数
  
main() {
    // 通过parseFloat64函数将“30.0”字符串转为Option<Float64>变量optValue
    var optValue: Option<Float64> = Float64.tryParse("30.0")
    // 通过match表达式将optValue转为Float64类型的value变量，当Option为无值时则浮点型为-1.0
    var value: Float64 = match(optValue){
        case Some(flt) => flt
        case None => 0.0
    }
    print("${value}\n") // 打印value变量
}

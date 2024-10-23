// 仓颉0.53.4版本不再支持Result类型
main() {
    var value : Result<Float64> = Err(Exception()) 
    let res = value ?? -1.0 // 当value为Err时，取得默认值为-1.0
    println("res ： ${res}") // 打印res结果
}

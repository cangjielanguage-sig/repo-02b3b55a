main() {
    var value : ?Float64 = None // value为None
    let res = value ?? -1.0 // 当value为None时，取得默认值为-1.0
    print("res ： ${res}\n") // 打印res结果
}

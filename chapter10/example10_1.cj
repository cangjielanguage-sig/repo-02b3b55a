func test(value : Float32) {
    "${value}"
}

main() {
    let function : (Float32) -> String = test // 将test函数赋值给function
    let res = function(3.0) // 调用function函数
    println(res)
}

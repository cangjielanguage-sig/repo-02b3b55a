// 全局函数
func outputData(value : Int64) {
    println("Data : ${value}")
}


main() {
    // 嵌套函数
    func outputData(value : Float64) {
        println("Data : ${value}")
    }
    outputData(20) // 调用全局函数outputData(value : Int64)
    outputData(3.4) // 调用嵌套函数outputData(value : Float64)
}

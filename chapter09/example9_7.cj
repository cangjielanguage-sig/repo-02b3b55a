// 当调用test函数时，实参value如果为0，则会抛出异常。
func test(value : Int64) {
    if (value == 0) {
        throw Exception("value不能为0.")
    } else {
        println("value值为:${value}")
    }
}

main() {
    try {
        test(0) // 调用test函数
    }
    catch(e : Exception) {
        println(e) // 输出异常信息
    }
}

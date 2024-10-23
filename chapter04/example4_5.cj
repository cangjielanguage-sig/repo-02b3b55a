main() {
    addTwoNumber(a : 3, b : 6) // 调用相加函数
}

// 相加函数，参数a和b分别为加数和被加数
func addTwoNumber(a! : Int64, b! : Int64) { 
    var res = a + b
    print("两数相加结果为:${res}\n") 
} 

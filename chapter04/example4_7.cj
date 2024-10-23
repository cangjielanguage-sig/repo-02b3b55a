main() {
    addNumbers(1, 2) // 仅传递参数a和b的值，2个数相加
    addNumbers(1, 2, c : 3) // 传递参数a、b、c的值，3个数相加
    addNumbers(1, 2, c : 3, d : 4) // 传递参数a、b、c、d的值，4个数相加
}

// 相加函数，参数a和b分别为加数和被加数
func addNumbers(a : Int64, b : Int64, c! : Int64 = 0, d! : Int64 = 0) { 
    var res = a + b + c + d
    print("相加结果为:${res}\n")
} 

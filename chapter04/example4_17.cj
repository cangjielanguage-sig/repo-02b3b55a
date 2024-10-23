main() {
    var res1 = addTwoNumber(3, 6) // 两个参数均为整型
    print("res1 : ${res1}\n")
    var res2 = addTwoNumber(3.0, 6.0) // 两个参数均为浮点型
    print("res2 : ${res2}\n")
}

func addTwoNumber(a : Int64, b : Int64): Int64  {  // 传递2个整型参数
    return a + b  
} 
func addTwoNumber(a : Float64, b : Float64) : Float64 { // 传递2个浮点型参数
    return a + b 
}

main() {
    var value = 1 // 定义value变量的值为1
    match (value) {
        case 0 =>  // 当value为0时
            print("the value is 0\n") 
        case 1 =>  // 当value为1时
            print("the value is 1\n")
        case _ =>  // 当value既不为0也不为1时
            print("the value is neither 0 nor 1\n")
    }
}

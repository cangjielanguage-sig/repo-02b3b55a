main() {
    printNumbers(0) // 从0打印到500
    print("\n") // 换行符
}
// 从参数a的值开始打印数值，直到500结束
func printNumbers(a : Int64) : Unit { 
    print("${a} ") // 打印参数a，注意后方的空格，用于与下一个产生间隔
    if (a < 500) { // 当参数a还没有到达500时，打印a + 1的值
        printNumbers(a + 1) 
    }
}

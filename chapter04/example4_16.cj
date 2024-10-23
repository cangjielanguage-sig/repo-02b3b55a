main() {
    for (i in 0..20) { // i值从0到19，共20个值
        print("${fibonacciSeq(i)} ") // 打印斐波纳契数列的第i个值
    }
    print("\n") // 打印换行符
}

// 获取斐波纳契的第index值
func fibonacciSeq(index : Int64) : Int64{
    // 如果index值为0或者1，那么数列值均为1
    if (index == 0 || index == 1) {
        return 1
    }
	// 如果index值大于1，那么其数列值为前两个数列值的加和
    return fibonacciSeq(index - 2) + fibonacciSeq(index - 1)
}

// 斐波那契序列
class FibonacciSeq  { 

    // 获取斐波纳契的第index值
    operator func [](index : Int64) : Int64{
        // 如果index值为0或者1，那么数列值均为1
        if (index == 0 || index == 1) {
            return 1
        }
        // 如果index值大于1，那么其数列值为前两个数列值的加和
        return this[index - 2] + this[index - 1]
    }

}
main() {
    // 斐波那契序列对象
    let f = FibonacciSeq()
    for (i in 0..20) { // i值从0到19，共20个值
        print("${f[i]} ") // 打印斐波纳契数列的第i个值
    }
    print("\n") // 打印换行符
}

// 仓颉0.53.4版本不支持
main() {
    // 定义奇数列表list
    var list : List<Int64>  = List<Int64>(10, { i => i * 2 + 1})
    // 遍历列表list
    for (i in 0..10) {
        let element = list[i] // 获取list的第i个元素
        print("${element}") // 打印list的第i个元素
    }
    println("") // 打印换行符
}

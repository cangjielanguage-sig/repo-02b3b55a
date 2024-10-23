import std.collection.*

main() {
    // 通过Lambda表达式定义ArrayList
    var buf : ArrayList<Int64>  = ArrayList<Int64>(3, { i => i * 2 + 1}) 

    // 遍历数组buf
    for (i in 0..buf.size) { // 区间的最大值为arr1的长度
        let element = buf[i] // 获取arr1的第i个元素
        print("${element} ") // 打印arr1的第i个元素
    }
    println("") // 打印换行符
}

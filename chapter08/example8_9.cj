main() {
    // 定义数组arr
    var arr = Array<Int64>([1, 2, 3])
    println("arr的第1索引元素 : ${arr[1]}")
    arr[1] = 4 // 改变arr的第1索引元素
    println("改变后的arr数组 : " + arr.toString())
}

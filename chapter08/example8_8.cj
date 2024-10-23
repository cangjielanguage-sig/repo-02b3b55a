main() {
    // 定义数组arr1
    var arr1 = Array<Int64>([1, 2, 3])
    // 遍历数组arr1
    for (i in 0..arr1.size) { // 区间的最大值为arr1的长度
        let element = arr1[i] // 获取arr1的第i个元素
        print("${element} ") // 打印arr1的第i个元素
    }
    println("") // 打印换行符
    println("arr1 : " + arr1.toString()) // 通过toString()函数打印数组arr1

    var arr2 = arr1[0..2] // 数组截取
    println("arr2 : " + arr2.toString()) 
}


import std.collection.*

// 计算2个整型矩阵的加和
func add(a : Array<Array<Int64>>, b : Array<Array<Int64>>) : Option<Array<Array<Int64>>>{

    // 行数不同，返回None
    if (a.size != b.size) { return None }
    // 定义用于存储结果的ArrayList
    var buf : ArrayList<Array<Int64>> = ArrayList<Array<Int64>>()

    for (i in 0..a.size) {
        // 获取第i行的数据
        let a_1 : Array<Int64> = a[i]
        let b_1 : Array<Int64> = b[i]
        // 列数不同，返回None
        if (a_1.size != b_1.size) { return None }
        // 定义存储存储每一行结果的ArrayList
        var buf_1 : ArrayList<Int64> = ArrayList<Int64>()
        for (j in 0..a_1.size) {
            // 获取第j行的数据
            let a_1_1 : Int64 = a_1[j]
            let b_1_1 : Int64 = b_1[j]
            // 元素相加
            let res = a_1_1 + b_1_1
            // 将元素相加结果添加到buf_1中
            buf_1.append(res)
        }
        // 将每一行的相加结果添加到buf中
        buf.append(Array<Int64>(buf_1))
    } 
    // 返回结果
    return Array<Array<Int64>>(buf)
}

main() {
    // 第一个矩阵arr1
    let arr1 = Array<Array<Int64>>(3, {i => Array<Int64>(3, {j => (i + 1) * (j + 1)})})
    println("arr1 :" + arr1.toString())
    // 第二个矩阵arr2
    let arr2 = Array<Array<Int64>>(3, {i => Array<Int64>(3, {j => i * j})})
    println("arr2 :" + arr2.toString())
    // 矩阵相加
    let res = add(arr1, arr2)
    // 输出相加结果
    match (res) {
        case Some(v1) => println(v1)
        case None => println("相加错误，矩阵行数或列数不相等!")
    }
}

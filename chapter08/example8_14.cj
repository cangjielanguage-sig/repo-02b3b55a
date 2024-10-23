main() {
    // 多维列表
    let list = [[1,2], [3,4]]
    println(list[0][0]) // 第0行第0列的元素
    println(list[1][1]) // 第1行第1列的元素
    // 遍历多维列表
    for (i in 0..2) {
        for (j in 0..2) {
            println("第${i}行第${j}列的元素:${list[i][j]}")
        }
    }
}

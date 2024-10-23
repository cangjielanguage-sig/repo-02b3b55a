import std.collection.*

// 扩展Array<Int64>
extend Array<Int64>{
    // 累积迭代函数reduce ： 
    func reduce(lbd : (Option<Int64>, Int64) -> Int64) : Option<Int64> {
        // 临时变量：累积迭代运算结果
        var res : Option<Int64> = None
        // 遍历集合中的元素
        for (element in this) {
            // 分别对各个元素进行累积迭代运算
            res = lbd(res, element)
        }
        // 返回累积迭代运算结果
        return res
    }
}


main() {
    // 定义List类型的list变量
    var list = [1,3,4,8,3,9,0,20,5]
    // 通过累计迭代函数处理list变量，求所有元素的和
    let sum = list.reduce({
        // previous为公共的累积迭代变量，current为当前元素
        previous, current => 
            // 公共的累积迭代变量和当前元素的加和
            // 注意：处理第1个元素时，previous为None
            (previous ?? 0) + current
    })
    println("所有元素的和 : " + sum.getOrThrow().toString())

    // 求最大值
    // 通过累计迭代函数处理list变量，求所有元素的最大值
    let max = list.reduce({
        previous, current => 
            // 公共的累积迭代变量和当前元素的最大值
            if ((previous ?? current) < current) { current } else { previous ?? 0 }
    })
    println("所有元素的最大值 : " + max.getOrThrow().toString())
}

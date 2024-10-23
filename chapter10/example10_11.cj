import std.collection.*

// 扩展Array<T>
extend Array<Int64>{
    // 映射函数map ： 
    public func map(lbd : (Int64) -> Int64) : Array<Int64> {
        // 临时变量：结果集合
        let buf : ArrayList<Int64> = ArrayList<Int64>()
        // 遍历集合中的元素
        for (element in this) {
            // 通过Lambda表达式lbd处理元素并返回新的元素
            let newelement = lbd(element)
            // 将新的元素放在结果集合中
            buf.append(newelement)
        }
        // 返回结果集合
        return Array<Int64>(buf)
    }
}

main() {
    // 定义Array类型的list变量
    var list = [1,3,4]
    // 通过映射函数处理list变量，分别求得每个元素的平方并返回结果
    list = list.map({v => v * v})
    // 输出处理后的list变量
    println(list)
}

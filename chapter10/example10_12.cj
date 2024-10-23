import std.collection.*

// 扩展Array<Int64>
extend Array<Int64> {
    // 过滤器函数filter ： 
    func filter(lbd : (Int64) -> Bool) : Array<Int64> {
        // 临时变量：结果集合
        let buf : ArrayList<Int64> = ArrayList<Int64>()
        // 遍历集合中的元素
        for (element in this) {
            // 通过Lambda表达式lbd处理元素并返回判断结果
            let res = lbd(element)
            // 符合判断的元素放在结果集合中
            if (res) {
                buf.append(element)
            }
        }
        // 返回结果集合
        return Array<Int64>(buf)
    }
}

main() {
    // 定义List类型的list变量
    var list = [1,3,4,8,3,9,0,20,5]
    // 通过过滤器函数处理list变量，取得所有大于5的元素组成新的集合
    list = list.filter({v => v > 5})
    // 输出处理后的list变量
    println(list)
}

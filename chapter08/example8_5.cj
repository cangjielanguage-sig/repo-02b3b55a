// 仓颉0.53.4版本不支持
main() {
    var list : List<Int64>  = List<Int64>(10, { i => i})
    println("原始列表为:" + list.toString()) 

    // 第1索引到第4索引的元素组成新的列表
    var list2 = list[1..5] 
    println("第1索引到第4索引的元素列表为:" + list2.toString()) 

    // 第0、2、4、6、8索引的元素组成新的列表 
    var list3 = list.slice(0..10:2) 
    println("第0、2、4、6、8索引的元素列表为:" + list3.toString()) 
}

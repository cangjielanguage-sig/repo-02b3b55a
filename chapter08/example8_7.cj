// 仓颉0.53.4版本不支持
main() {
    // 创建10个元素的列表list
    var list : List<Int64>  = List<Int64>(10, { i => i }) 
    println("列表list为: ${list.toString()}") 
    println("列表list的长度为: ${list.size}") 

    var list2 : List<Float32> = [] // list2为空列表
    println("列表list2的长度为: ${list2.size}") 
    println("列表list2是否为空列表？ ${list2.isEmpty()}") 
    // 创建3个元素均为true的Bool类型的列表
    var list3 : List<Bool> = [true, true, true]  
    // 将列表的索引1位置的元素修改为false，并将结果赋值回list3
    list3 = list3.set(1, false) 
    println("列表list3为：${list3.toString()}")
    // list4为6个元素的Uint8列表
    var list4 : List<UInt8> = [10, 7, 9, 3, 0, 22] 
    println("列表list4为：${list4.toString()}")
    let list5 = list4.reverse() // 反转list4,赋值给list5
    println("列表list5(反转list4)为：${list5.toString()}")
    let list6 = list4.sort() // 升序排列list4中的元素,赋值给list6
    println("列表list6(升序排列list4)为：${list6.toString()}")
    let list7 = list4.sortDescending() // 降序排列list4中的元素,赋值给list7
    println("列表list7(降序排列list4)为：${list7.toString()}")
}

import std.collection.HashSet

main() {
    var set : HashSet<Int64>  = HashSet<Int64>([2, 3, 6]) 
    // 1. 通过toString函数输出HashSet中所有的元素
    println(set.toString())
    // 2. 通过遍历输出HashSet中所有的元素
    for (element in set) { // 这里的element变量即为set中的元素
        print("${element} ") // 打印element变量
    }
    println("") // 换行
}

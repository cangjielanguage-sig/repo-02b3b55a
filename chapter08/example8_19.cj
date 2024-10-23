import std.collection.HashSet

main() {
    var hs : HashSet<Int64>  = HashSet<Int64>() 
    hs.put(1)
    hs.put(2)
    hs.put(3)
    hs.put(3) // 添加无效
    hs.putAll([2, 4, 5, 6]) // 添加元素2无效
    println(hs.toString())
}

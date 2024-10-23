import std.collection.HashSet

main() {
    var hs : HashSet<Int64>  = HashSet<Int64>([1, 2, 3, 4, 5]) 
    hs.remove(1)
    hs.remove(2)
    hs.remove(2) // 删除无效
    hs.removeAll([5, 6]) // 删除元素6无效
    println(hs.toString())
}

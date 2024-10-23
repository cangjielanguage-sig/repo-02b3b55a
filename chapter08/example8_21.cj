import std.collection.HashSet

main() {
    var hs : HashSet<Int64>  = HashSet<Int64>([1, 2, 3, 4, 5]) 
    hs.retainAll(HashSet<Int64>([4, 5, 6])) // 求2个HashSet的交集
    println(hs.toString()) 
}

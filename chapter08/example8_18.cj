import std.collection.HashSet

main() {
    var hs = HashSet<String>(["青龙", "白虎", "朱雀", "玄武"])
    // 遍历HashSet
    for (element in hs) {
        println(element)
    }
}

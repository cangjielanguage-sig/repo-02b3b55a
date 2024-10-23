import std.collection.HashSet
  
main() {
    var hs : HashSet<String> = HashSet<String>(["abc", "def", "ghi"])
    if (hs.contains("def")) {
        println("hs中包含def字符串")
    }
    if (hs.containsAll(["abc", "ghi"])) {
        println("hs中包含abc和ghi字符串")
    }
}

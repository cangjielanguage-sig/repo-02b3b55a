import std.collection.HashMap

main() {
    var hm = HashMap<String, Int64>()
    hm.put("温度", 29)
    hm.put("湿度", 50)
    hm.put("风速", 2)
    hm.put("风向", 45)
    // 遍历HashMap
    for (kv in hm) {
        println("${kv[0]} : ${kv[1]}")
    }
}

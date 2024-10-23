import std.collection.HashMap
  
// 打印当前温度
func printTemperature(temp : Option<Int64>) {
    match(temp) {
        case Some(v) => println("当前温度:${v}")
        case None => println("温度获取失败")
    }
}

main() {
    var hm = HashMap<String, Int64>()
    hm.put("温度", 29) // 设置键值对
    printTemperature(hm.get("温度")) // 通过键获取值
    hm.put("温度", 24) // 修改键值对
    printTemperature(hm.get("温度")) // 通过键获取值
    hm.remove("温度") // 删除键值对
    printTemperature(hm.get("温度")) // 通过键获取值
    hm.put("湿度", 50)
    println("hm的键值对个数:${hm.size}")
    println("hm是否为空? ${hm.isEmpty()}")
}

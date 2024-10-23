import encoding.json.*

main() {
    // 定义包含JSON数据的字符串
    let jsonStr = """
        [
            {
                "name" : "白菜",
                "price" : 1.2
            },
            {
                "name" : "土豆",
                "price" : 0.8
            }
        ]
    """
    // 将字符串转换为JsonValue对象
    let jsonValue = JsonValue.fromStr(jsonStr)
    // 将JsonValue对象转换为字符串并输出
    println("转换为字符串:")
    println(jsonValue.toString())
    println("转换为字符串(含换行和缩进):")
    println(jsonValue.toJsonString())
}

import encoding.json.*
import std.collection.*

main() {
    let jStr = """
        [
            {
                "name": "白菜",
                "price": 1.200000
            },
            {
                "name": "土豆",
                "price": 0.800000
            }
        ]
    """
    // 将字符串转换为JsonValue对象
    let jValue = JsonValue.fromStr(jStr)
    // 将JsonValue对象转换为JsonArray对象
    let jArray : JsonArray = jValue.asArray()
    // 遍历JsonArray数组
    for (i in 0..jArray.size()) {
        // 将JsonArray数组中的元素转换为JsonObject对象
        let jObject = jArray.get(i).getOrThrow().asObject()
        // 获取并输出JsonObject对象中的name属性和price属性
        if (jObject.containsKey("name") && jObject.containsKey("price")) {
            let name = jObject.get("name").getOrThrow().asString()
            let price = jObject.get("price").getOrThrow().asFloat()
            println("名称:${name.getValue()} ,价格:${price.getValue()}")
        }

    }

}

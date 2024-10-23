import std.random.*

main() {
    // 创建Random对象，种子值随机
    var random = Random()
    // 生成随机的布尔值
    let bool = random.nextBool()
    println("随机布尔值:${bool}")
    // 生成随机的Int64整型值
    let value = random.nextInt64()
    println("随机整型值:${value}")
    // 生成随机最大不超过10的Int64整型值
    let value2 = random.nextInt64(10)
    println("随机整型值(不超过10):${value2}")
    // 生成随机的Float32浮点型值
    let value3 = random.nextFloat32()
    println("随机浮点型值:${value3}")
}

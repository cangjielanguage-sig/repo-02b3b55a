main() {
    // subtract函数为(Int64, Int64) -> Int64类型
    let subtract = {v1 : Int64, v2 : Int64 => 
        v1 - v2
    }
    // 调用subtract函数
    let res = subtract(10, 2)
    println("计算结果:${res}")
}

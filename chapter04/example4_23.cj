import std.math.*

// 计算1-cos2x，其中x为角度
func comp(x : Float64) {
    1.0 - cos(2.0 * x / 180.0 * Float64.PI)
}

main() {
    let res = comp(45.0)
    println(res)
}

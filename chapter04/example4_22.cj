import std.math.*

// 计算a和b的几何平均数
func gmean(a : Float64, b : Float64) {
    sqrt(a * b)
}

main() {
    // 计算2和3个几何平均数
    let res = gmean(2.0, 3.0)
    println(res)
}

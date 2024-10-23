foreign func hello() : Unit
foreign func add(a : Int64, b : Int64) : Int64
foreign func isOdd(value : Int64) : Bool

main() {
    // 调用hello函数
    unsafe { hello() }
    // 调用add函数
    let res = unsafe { add(1, 2) }
    println("1 + 2 = ${res}")
    // 调用isOdd函数
    let res2 = unsafe { isOdd(41) }
    println("41是否为奇数? ${res2}")

}

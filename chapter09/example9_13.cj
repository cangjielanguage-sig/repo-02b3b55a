// 仓颉0.53.4版本不再支持Result类型
main() : Unit {
    let res = Result<Bool>.Ok(true)
    // 由于res的值为Ok(true)，所以value值为true
    let value = res.getOrThrow() 
    println("value : ${value}")

    let res2 = Result<Bool>.Err(Exception("异常"))
    try {
        // res2为Err(Exception("异常"))，所以getOrThrow()抛出异常
        let value2 = res2.getOrThrow()
    } catch (e : Exception) {
        println(e)
    }
}

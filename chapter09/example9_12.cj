// 仓颉0.53.4版本不再支持Result类型
func test() : Result<String> {
    let value = Result<String>.Ok("result")
    let res = value! // 由于value为Ok("result")，所谓value!为"result"
    println(res) 
    let value2 = Result<String>.Err(Exception())
    let res2 = value2! // 由于value2包含异常，所以函数范围
    return Ok(res2) // 不执行
}

main() : Unit {
    let res = test() ?? "存在异常"
    println(res)
}

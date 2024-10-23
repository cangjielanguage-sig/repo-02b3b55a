// 仓颉0.53.4版本不再支持Result类型
// 通过年龄推导年龄阶段
func agePeriod(age : Int8) : Result<String> {
    match {
        case age <= 0 => return Err(Exception("年龄超出范围."))
        case age < 18 => return Ok("未成年")
        case age < 45 => return Ok("青年")
        case age < 60 => return Ok("中年")
        case age < 120 => return Ok("老年")
        case _ => return Err(Exception("年龄超出范围."))
    }
}

// 输出年龄阶段结果
func printResult(res : Result<String>) {
    match (res) {
        case Ok(v) => println(v)
        case Err(e) => println(e)
    }
}

main() {
    let res = agePeriod(20) // 20岁的年龄阶段是青年
    printResult(res)
    let res2 = agePeriod(-2) // -2岁：年龄超出范围
    printResult(res2)
}

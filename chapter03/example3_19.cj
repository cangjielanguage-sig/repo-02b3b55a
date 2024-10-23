enum Week {
    Sun | Mon | Tue | Wed | Thu | Fri | Sat
}

main() {
    var day = Sun // 星期日
    match (day)
    {
        case Sun | Sat =>  // 对于仓颉0.53.4版本进行了语法调整
            print("周末可以休息了!\n") 
        case Mon | Tue | Wed | Thu | Fri =>  // 对于仓颉0.53.4版本进行了语法调整
            print("工作日要加油学习工作呀!\n")
        case _ => () // 通配符模式，用于“兜底”
    }
}

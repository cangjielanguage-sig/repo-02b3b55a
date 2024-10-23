// 输出T类型t变量的内容
func dump<T>(t : T) where T <: ToString {
    let str = t.toString()
    println(str)
}

main() : Unit{
    // 定义浮点型变量value
    let value = 2.0
    // 通过dump函数输出value的内容
    dump(2.0)
}

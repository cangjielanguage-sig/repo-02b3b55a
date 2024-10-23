// 将T1和T2类型的值转换为T1*T2元组的值
func tuple<T1, T2>(t1 : T1, t2 : T2) : (T1, T2) {
    return (t1, t2)
}

main() : Unit{
    // 通过tuple创建元组data
    let data = tuple<String, Int64>("身高", 187)
    // 打印data元组内容
    println("${data[0]} : ${data[1]}")
}

import std.time.*

main() : Unit {
    // 当前时间对象
    let time = DateTime.now()
    // 输出时间信息
    println(time)
    println("年 : " + time.year.toString())
    println("月 : " + time.month.toString())
    println("日 : " + time.dayOfYear.toString())
    println("时 : " + time.hour.toString())
    println("分 : " + time.minute.toString())
    println("秒 : " + time.second.toString())
    println("Unix时间 : " + time.inUTC().toString())
    println("时区 : " + time.zone.toString())

}

// 仓颉 0.53.4 API变更，不支持此代码，未更新代码
import std.time.*

main() : Unit {
    // 当前时间对象 计时起点
    let time = DateTime.now()
    // 线程休眠2秒钟
    sleep(2000*1000*1000)
    // 当前时间与计时起点的时间间隔
    let dur = DateTime.since(time)
    // 输出程序运行时间，单位毫秒
    println("程序运行时间: ${dur.milliseconds()}毫秒")
}

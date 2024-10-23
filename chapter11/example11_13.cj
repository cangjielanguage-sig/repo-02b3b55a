import std.sync.*
import std.time.*
import std.collection.*

// 已经运行的线程数量
var threadCount = AtomicInt64(0)

// 出售1张车票
func newThread() {
    // 创建线程
    spawn {
        threadCount.fetchAdd(1)
        sleep(100*Duration.millisecond)
    }
}

main() {
    // list变量用于存储线程的Future值
    let list = ArrayList<Future<Unit>>()

    // 创建1000个线程
    for (i in 0..1000) {
        list.append(newThread())
    }
    // 等待所有的线程结束
    for (fut in list) {
        fut.get()
    }
    // 运行的线程数量
    let count = threadCount.load()
    println("运行的线程数量: ${count}")
}

import std.sync.*
import std.time.*

// 出售车票，仅剩下一张票
var ticketCount = AtomicInt64(1)

// 出售1张车票
func saleOneTicket() {
    // 创建线程
    spawn {
        var current = ticketCount.load() // 当前票数
        sleep(10*Duration.millisecond)
        if (current > 0) {
            // 通过CAS方式尝试出票
            let res = ticketCount.compareAndSwap(current, current - 1)
            if (res) {
                print("出售1张票!剩余票数: ${current - 1}\n")
            } else {
                print("出票失败, 请重试!\n")      
            }
        } else {
            print("票已经售光!剩余票数: ${current}\n")
        }
    }
}

main() {
    saleOneTicket()
    saleOneTicket()
    sleep(1000*Duration.millisecond) // 延时主线程，保证其子线程能够正常执行结束
}

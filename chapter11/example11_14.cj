import std.sync.*
import std.time.*

// 出售车票，仅剩下一张票
var ticketCount = AtomicInt64(1)

// 出售1张车票
func saleOneTicket() {
    // 创建线程
    spawn {
        var current = ticketCount.fetchSub(1) // 尝试取出1张票
        sleep(Duration.millisecond)
        if (current - 1 < 0) {
            // 取出1张票后发现剩余票数不合法，所以将尝试取出来的票退回
            current = ticketCount.fetchAdd(1)
            print("票已经售光!剩余票数: ${current + 1}\n")
        } else {
            print("出售1张票!剩余票数: ${current - 1}\n")
        }
    }
}

main() {
    saleOneTicket()
    saleOneTicket()
    sleep(1000*Duration.millisecond)// 延时主线程，保证其子线程能够正常执行结束
}

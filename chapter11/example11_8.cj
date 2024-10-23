import std.sync.*
import std.time.*

// 出售车票，仅剩下一张票
var ticketCount = 1

// 互斥锁变量
var mutex = ReentrantMutex() 

// 出售1张车票
func saleOneTicket() {
    // 创建线程
    spawn {
        if (mutex.tryLock()) {// 尝试对互斥锁加锁
            // =================== 临界区 ===================  
            // 判断是否存在剩余票
            if (ticketCount > 0) {
                sleep(10*Duration.millisecond)
                ticketCount -- // 出售车票
                print("出售1张票!剩余票数: ${ticketCount}\n")
            } else {
                print("票已经售光!剩余票数: ${ticketCount}\n")
            }
            // =================== 临界区 ===================  
            mutex.unlock() // 对互斥锁解锁
        } else {
            print("票务系统正忙\n")
        }

    }
}

main() {
    saleOneTicket()
    saleOneTicket()
    sleep(1000*Duration.millisecond)// 延时主线程，保证其子线程能够正常执行结束
}

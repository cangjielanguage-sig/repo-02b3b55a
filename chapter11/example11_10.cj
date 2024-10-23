// 仓颉0.53.4版本不支持
import std.sync.*
import std.time.*

// 互斥锁变量
var mtx = ReentrantMutex() 
// 与mtx相关联的条件变量
var condition = mtx.newCondition()

// 创建新的线程，进行某种运算
func newThread() {
    spawn {
        println("开始运算...")
        sleep(1000*Duration.millisecond)
        println("结束运算...")
        condition.notify() // 通知主线程运算结束
    }
}

main() {
    newThread()
    synchronized(mtx) {
        condition.wait() // 等待子线程的结束运算
    }
    println("程序结束...")
}


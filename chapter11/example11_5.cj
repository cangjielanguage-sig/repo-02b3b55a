import std.sync.sleep
import std.time.Duration
main() {
    // 创建新的线程，暂停线程一段时间后，返回值"主线程，我爱你"
    let future : Future<String> = spawn { 
        sleep(Duration.millisecond)
        return "主线程，我爱你!"
    }
    
    try {
        // 等待并输出子线程的返回值，等待时间不超过1000ns
        let res = future.get()
        println("你的爱意已收到:" + res)
    } catch (e : Exception) {
        println("等不到的爱!" + e.toString())
    }
}

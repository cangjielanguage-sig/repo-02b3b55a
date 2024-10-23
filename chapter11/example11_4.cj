import std.sync.sleep
import std.time.Duration

main() {
    // 创建新的线程，计算1到100的累加和
    let res : Future<Int64> = spawn { 
        var sum = 0 
        for(i in 1..100) {
            sleep(Duration.millisecond) // 暂停子线程1毫秒
            sum += i
        }
        return sum
    }
    // 输出1到100的累加和
    let sum = res.get() 
    println("1到100的累加和:${sum}.")
}

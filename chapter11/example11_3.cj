import std.sync.sleep
import std.time.{Duration}

main() {
    spawn {
        sleep(Duration.millisecond) // 主线程暂停1微秒
        println("子线程输出!")
    }
    println("主线程输出!")
}

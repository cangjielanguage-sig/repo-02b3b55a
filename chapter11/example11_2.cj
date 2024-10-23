import std.sync.sleep
import std.time.{Duration, DurationExtension}

main() {
    spawn {
        println("子线程输出!")
    }
    println("主线程输出!")
    sleep(Duration.millisecond) // 主线程暂停1微秒
}

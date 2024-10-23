import std.sync.sleep
import std.time.{Duration, DurationExtension}

main() {
    for(index in 0..10) {
        sleep(1000* Duration.millisecond) // 暂停线程1秒
        println("计时器:${index + 1}秒")
    }
}

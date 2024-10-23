
// 仓颉0.53.4版本不支持
import std.io.*

main() {
    var strStream = StringStream("响水池中池水响，黄金谷里谷金黄。")

    let chr1 = strStream.indexOf('池').getOrThrow()
    println("第一次出现‘池’的位置:${chr1}")
    let str1 = strStream.indexOf("黄金").getOrThrow()
    println("第一次出现“黄金”的位置:${str1}")
    
    let chr2 = strStream.lastIndexOf('金').getOrThrow()
    println("最后一次出现‘金’的位置:${chr2}")
    let str2 = strStream.lastIndexOf("池水").getOrThrow()
    println("最后一次出现“池水”的位置:${str2}")
}

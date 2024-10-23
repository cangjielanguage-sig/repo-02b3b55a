// 仓颉0.53.4版本不支持
import std.io.*

main() {
    // str包含扩展平面的Unicode字符
    let str = "cangjie.love是仓颉语言教程的网站。\u{1F99F}"
    var fs: FileStream = FileStream("./test.txt") 
    try {
        if (fs.openFile()){
            var res = fs.write(str) // 写入
            println(fs.readAllText()) // 读取
            fs.flush()
        }
    } catch (e : Exception) {
        println(e) // 捕获异常
    } finally {
        fs.close() // 关闭文件
    }
}

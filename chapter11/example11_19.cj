// 仓颉 0.53.4不支持
import std.sync.*
import std.time.*
import net.http.*

main() {
    let header = Header()
    // 为header添加键值对
    header.append("Content-Type", "text/plain")
    header.append("Content-Length", "50")
    header.append("Date", Time.now().toString())
    header.append("Server", "Apache")
    header.append("Set-Cookie", "user=dongyu")
    header.append("Set-Cookie", "userid=2001")
    // 为header设置键值对
    header.set("Content-Type", "text/html")
    // 将header转换为流并输出
    var ss = StringStream("")
    header.write(ss)
    println(ss.toString())

}

import net.http.*
import std.time.*
import std.io.*
import encoding.url.*

main() {
    // 解析URI
    let url = URL.parse("http://www.cangjie.love:8080/path1/path2.cj?uid=1001&pwd=123#top")
    println("协议 : " + url.scheme)
    // println("网络位置（主机和端口） : " + url.hostName)
    println("路径 : " + url.path)
    println("原始路径 : " + url.rawPath)
    // println("强制查询 : ${url.forceQuery}")
    // println("查询字符串 : " + url.rawQuery)
    // println("片段 : " + url.fragment)
    // println("原始URI : " + url.rawurl)

    println("主机 : " + url.hostName)
    println("端口 : " + url.port)
    // println("是否为绝对路径 : ${url.isAbs()}")
    // println("路径和查询字符串 : " + url.requestURI())

}

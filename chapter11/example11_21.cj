// 仓颉 0.53.4 API变更，不支持此代码，未更新代码
import net.http.*
import std.time.*
import std.io.*

main() {

    let route = Route()
    let handler = FuncHandler({w, r => 
        match (r.method) {
            case GET => println("请求方法: GET")
            case POST => println("请求方法: POST")
        }
        println("URL : " + r.url.toString())
        println("HTTP版本 : " + r.proto)
        // 将Header转换为字符串并输出
        println("请求头 Header : ")
        var ss1 = StringStream("")
        r.header.write(ss1)
        println(ss1.toString())
        // 将请求体body转换为字符串并输出
        println("请求体 Body : ")
        var ss2 = (r.body as StringStream) ?? StringStream("")
        println(ss2.toString())
        println("transferEncoding: ${Array<String>(r.transferEncoding)}")

        println("是否关闭 isClose : ${r.isClose}")
        println("请求主机 ： " + r.host)

        println("请求尾 Trailer : ")
        var ss3 = (r.trailer as StringStream) ?? StringStream("")
        println(ss3.toString())
        println("远程地址 remoteAddr : " + r.remoteAddr)
        println("请求的URI requestURI : " + r.requestURI)
        println("请求内容长度 contentLength : ${r.contentLength}")

        w.write("ok".toUtf8Array())
        w.writeStatusCode(200)
    })
    route.handle("/test", handler)
    var srv = Server(route)
    srv.port = 8080
    srv.readTimeout = Duration.second(10)
    srv.writeTimeout = Duration.second(10) 
    srv.listenAndServe()
}

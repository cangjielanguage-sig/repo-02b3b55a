import net.http.*
import std.time.*
import std.io.*

main() {

    // 创建Server对象，开始服务
    let server = ServerBuilder()
                        .addr("0.0.0.0")
                        .port(8080)
                        .readTimeout(10 * Duration.second) // 请求超时时间10秒
                        .writeTimeout(10 * Duration.second) // 响应超时时间10秒
                        .build()


    // 新闻URL及其处理Handler
    server.distributor.register("/setCookie", FuncHandler({ httpContext =>
        let cookie = Cookie("name", "value")
        httpContext.responseBuilder.header("Set-Cookie", "username").body("dongyu")

        httpContext.responseBuilder.header("content-type", "text/html;charset=utf-8")
        httpContext.responseBuilder.status(200)
        httpContext.responseBuilder.body("这是新闻界面.")
    }))
    
    server.serve()

}

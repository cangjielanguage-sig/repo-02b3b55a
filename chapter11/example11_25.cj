import net.http.*
import std.time.*
import std.io.*

main(): Int64 {
        
    // 创建Server对象，开始服务
    let server = ServerBuilder()
                        .addr("0.0.0.0")
                        .port(8080)
                        .readTimeout(10 * Duration.second) // 请求超时时间10秒
                        .writeTimeout(10 * Duration.second) // 响应超时时间10秒
                        .build()


    server.distributor.register("/usercheck", FuncHandler({ httpContext =>
    
        let username = httpContext.request.postForm.get("username").getOrThrow()
        let password = httpContext.request.postForm.get("password").getOrThrow()
        if (username == "dongyu" && password == "123456") {
            httpContext.responseBuilder.body("账号密码正确.")
        } else {
            httpContext.responseBuilder.body("账号密码错误.")
        }
        httpContext.responseBuilder.header("content-type", "text/html;charset=utf-8")
        httpContext.responseBuilder.status(200)
    }))
    
    server.serve()


    return 0
}

// 仓颉 0.53.4 API变更，不支持此代码，未更新代码
import net.http.*
import std.io.*

main() : Unit {
    // 创建客户端Client对象
    let client = Client()
    // 创建GET方法的请求对象
    let req = Request(GET, "http://localhost:8080/setCookie")
    // 请求中添加Cookie
    req.addCookie(Cookie("password", "123456"))
    // 发送请求
    let res = client.send(req)
    try {
        // 获得响应对象
        let response = res.getOrThrow()
        // 获取并打印响应对象中的Cookie
        let cookies = response.cookies()
        for (cookie in cookies) {
            println(cookie.toString())
        }
    } catch (e : Exception) {
        println(e)
    }
}

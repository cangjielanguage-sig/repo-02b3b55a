// 仓颉 0.53.4 API变更，不支持此代码，未更新代码
import net.http.*
import encoding.url.*

main() {

    // 定义URL对象url
    let url = URL.parse("http://localhost:8080").getOrThrow()

    // 创建2个测试用Cookie
    let cookie1 = Cookie("username", "dongyu")
    let cookie2 = Cookie("password", "123456")

    // 创建CookieJar
    let cookieJar = CookieJar()
    // 为url设置Cookie集合
    cookieJar.setCookies(url, Array<Cookie>([cookie1, cookie2]))

    // 通过url获取Cookie集合
    let cookies = cookieJar.cookies(url)

    // 打印Cookie集合中的Cookie数据
    for (cookie in cookies) {
        println(cookie.toString())
    }

}

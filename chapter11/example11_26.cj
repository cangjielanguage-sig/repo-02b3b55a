import net.http.*
import std.io.*

main() : Unit {
    // 创建Client对象
    let client = ClientBuilder().build()
    // 通过GET请求方法请求数据
    let res = client.get("http://localhost:8080/")
    println(res)
    client.close()

}

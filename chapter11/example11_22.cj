// 仓颉 0.53.4 API变更，不支持此代码，未更新代码
import net.http.*


main() {
    // 创建查询字符串
    let queryString = "username=dongyu&password=123456"
    // 通过查询字符串创建Form对象
    let form = Form(queryString)
    // 输出username表单项
    let username = form.get("username") ?? ""
    println("username : " + username)
    // 输出password表单项
    let password = form.get("password") ?? ""
    println("password : " + password)

    // 添加autologin表单项
    form.append("autologin", "true")
    // 设置autologin表单项
    form.set("autologin", "false")
    // 输出autologin表单项
    let autologin = form.get("autologin") ?? ""
    println("autologin : " + autologin)
}

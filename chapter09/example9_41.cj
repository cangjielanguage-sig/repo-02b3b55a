import std.console.*
import std.regex.*

extend String {
    // 判断字符串是否符合手机号码格式
    func isPhoneNumber() : Bool{
        let regex = Regex("^1[3|4|5|7|8][0-9]{9}$")
        let matchData = regex.matches(this.trimAscii())
        match (matchData){
            case Some(r)=> true
            case None => false 
        }
    } 
}


main() {
    // 输入邮箱
    print("请输入手机号码：")
    var oStr = Console.stdIn.readln() 
    // 注意裁剪字符串的最后一个回车符
    let username = oStr.getOrThrow().trimAscii() 
    if (!username.isPhoneNumber()) {
        println("您输入的手机格式不正确!")
        return
    }
    // 输入密码
    print("请输入密码：")
    oStr = Console.stdIn.readln() 
    // 注意裁剪字符串的最后一个回车符
    let password = oStr.getOrThrow().trimAscii()
    if (username == "15110090085" && password == "123456") {
        println("登录成功!")
    } else {
        println("登录失败!")
    }

}

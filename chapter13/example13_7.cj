import std.os.posix.*
import std.os.*


main() {
    // 获取主机名称
    println("主机名称:" + gethostname().toString())
    // 设置主机名称
    let res = sethostname(CString("mycomputer"))
    println(if (res == 0 ) { "修改成功!" } else { "修改失败!" } )
    // 获取用户ID
    println("用户ID:${getgid()}")
    // 获取用户组ID
    println("用户组ID:${getuid()}")
    // 获取PATH变量
    println("PATH:" + getEnv("PATH").getOrThrow())
}

import std.os.posix.*



// 写文件
func writeFile() {
    // 创建需要写入的字符串
    var str = CString("This is from Cangjie!")
    // 打开文件：可读写，如果没有文件则创建，权限为文件所有者具有读、写和执行权限
    var fd = `open`(CString("./res.txt"), O_RDWR | O_CREAT, S_IRWXU)
    // 写入文件
    let length = write(fd, str.getChars(), UIntNative(str.size))
    println("写入长度 : ${length}")
    // 关闭文件
    close(fd)
}

// 读文件
func readFile() {
    // 创建用于读取文本的字符串
    var str = CString("")
    // 获取文本字符串的指针
    var chars = str.getChars()
    // 打开文件res.txt，可读写
    var fd = `open`(CString("res.txt"), O_RDWR)
    // 读取文件内容
    var length = read(fd, chars , UIntNative(100))
    println("读取长度 : ${length}")
    println("读取内容 : " + str.toString())
    // 关闭文件
    close(fd)
}

main() {
    // 写文件
    writeFile()
    // 读文件
    readFile()
}

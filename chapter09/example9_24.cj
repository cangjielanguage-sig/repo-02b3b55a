import std.io.*
main() {
    let fs = FileStream("./test.txt") // 创建FileStream对象
    try {
        if (fs.openFile()) { // 打开文件
            println("文件打开成功")
            // 执行具体的文件操作
        }
    } catch(e : Exception) {
        println(e)
    } finally {
        fs.close() // 关闭 文件
    }
}

import std.io.*

// 读取文本文件
func readFile(filename : String) : String {
    var res = ""
    let fs = FileStream(filename) // 创建FileStream对象
    try {
        if (fs.openFile()) { // 打开文件
            res = fs.readAllText()
        }
    } catch(e : Exception) {
        println(e)
    } finally {
        fs.close() // 关闭文件
    }
    return res
}

// 写文本文件
func writeFile(filename : String, content : String) : Bool {
    let fs = FileStream(filename, OpenMode.ForceCreate) // 创建FileStream对象
    try {
        if (fs.openFile()) { // 打开文件
            fs.write(content)
            fs.flush() // 清空缓冲区
        }
    } catch(e : Exception) {
        println(e)
        return false
    } finally {
        fs.close() // 关闭文件
    }
    return true
}

// 仓颉0.53.4版本不支持
import std.io.*
main() {
    let fs = FileStream("./test.txt") // 创建FileStream对象
    try {
        if (fs.openFile()) { // 打开文件
            // 承载数据的字节数组（默认均初始化为0）
            var data = Array<UInt8>(10, { i => 0})
            // 从文件开头的第5个字节开始读取
            var n = fs.seek(5, SeekOrigin.BeginPos)
            println("当前的“光标”位置：${n}")
            // 读取数据到data字节数组
            var res = fs.read(data)
            fs.flush() // 清空缓冲区
            println(data.toString()) // 输出读取到数据
        }
    } catch(e : Exception) {
        println(e)
    } finally {
        fs.close() // 关闭文件
    }
}

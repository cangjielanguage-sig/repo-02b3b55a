// 仓颉0.53.4版本不支持
import std.io.*
main() {
    let fs = FileStream("./test.txt") // 创建FileStream对象
    try {
        if (fs.openFile()) { // 打开文件
            // 分别代表0、1、2、3、4、5的ASCII码
            var data = Array<UInt8>([0x30, 0x31, 0x32, 0x33, 0x34, 0x35])
            // 写入data字节数组
            var res = fs.write(data)
            fs.flush() // 清空缓冲区
        }
    } catch(e : Exception) {
        println(e)
    } finally {
        fs.close() // 关闭文件
    }
}	

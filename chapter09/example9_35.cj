// 仓颉0.53.4版本不支持
import std.io.*
import std.collection.*
import std.format.*

main() {
    // str包含扩展平面的Unicode字符
    let str = "cangjie.love是仓颉语言教程的网站。\u{1F99F}"
    println(str) // 打印str
    var fs: FileStream = FileStream("./test.txt") 
    try {
        if (fs.openFile()){
            var res = fs.write(str.toUTF16BE()) // 写入str字符串
            fs.flush()
        }
    } catch (e : Exception) {
        println(e) // 捕获异常
    } finally {
        fs.close() // 关闭文件
    }

}

// 字符字节数超出2时抛出的异常
class CharByteOverFlowException <: Exception {
    init() {
        this("请使用Unicode基本多文种平面的字符.")
    }
    init(str : String) {
        super(str)
    } 
}

extend String {
    // 将字符串转换为UTF16 BE文件存储的字节格式
    func toUTF16BE() : Array<UInt8> {
        // 字节结果ArrayList，以BOM开头
        var res = ArrayList<UInt8>([0xFE, 0xFF]) 
        for (itchar in this) { // 遍历字符串中的字符
            var byte : UInt32 = ord(itchar) // 将字符转换为字节格式
            if ((byte & 0xFFFF0000) != 0) { // 判断是否只包含2个字节
                throw CharByteOverFlowException()
            }
            let high = UInt8((byte & 0xFF00) >> 8) // 字节的高8位
            res.append(high)
            let low = UInt8(byte & 0x00FF) // 字节的低8位
            res.append(low)
        }
        return Array<UInt8>(res) // 将ArrayList转换成Array
    }
}

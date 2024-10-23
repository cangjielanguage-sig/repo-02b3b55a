// 仓颉0.53.4版本不支持
import std.io.*
import std.collection.*
import std.format.*

main() {

    var fs: FileStream = FileStream("./test.txt")
    if (fs.openFile()){
        var res = fs.write("cangjie.love是仓颉语言教程的网站。".toUTF16BE()) 
        fs.flush()
    }
    fs.close()

}

extend String {
    // 将字符串转换为UTF16 BE文件存储的字节格式
    func toUTF16BE() : Array<UInt8> {
        // 字节结果ArrayList，以BOM开头
        var res = ArrayList<UInt8>([0xFE, 0xFF]) 
        for (itchar in this)  { // 遍历字符串中的字符
            var byte : UInt32 = ord(itchar) // 将字符转换为字节格式
            let high = UInt8((byte & 0xFF00) >> 8) // 字节的高8位
            res.append(high)
            let low = UInt8(byte & 0x00FF) // 字节的低8位
            res.append(low)
        }
        return Array<UInt8>(res) // 将ArrayList转换成Array
    }
}

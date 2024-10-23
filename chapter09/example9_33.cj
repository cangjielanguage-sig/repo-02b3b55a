// 仓颉0.53.4版本不支持
import std.io.*
main() {
    var fs: FileStream = FileStream("./test.txt")
    if (fs.openFile()){
        // FE FF为BOM，4E D3为“仓”，98 89为“颉”
        var content = Array<UInt8>([0xFE, 0xFF, 0x4E, 0xD3, 0x98, 0x89])
        var res = fs.write(content) // 写入文件
        fs.flush()
    }
    fs.close()
}

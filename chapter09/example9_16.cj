import std.io.*
import std.fs.*
main() {
    // 创建FileInfo对象
    let filePath: Path = Path("./test.txt")
    if (File.exists(filePath))
    {
        return
    }
    var file: File = File.create(filePath) // 创建test.txt文件
    // 获取test.txt文件的绝对路径
    println("test.txt绝对路径:" + filePath.toCanonical().toString()) 
    // 获取test.txt文件的相对路径
    println("test.txt相对路径:" + filePath.toString()) 
    // 判断test.txt文件是否为只读
    println("test.txt是否为只读:${!file.canWrite()}") 
    File.move("./test.txt", "./test.txt.bk", true) // 移动文件

    // 创建FileInfo对象
    let file2Path = Path("./test2.txt")
    File.create(file2Path)// 创建test2.txt文件
    if(File.exists(file2Path)) { // 判断test2.txt文件是否存在
        File.delete(file2Path) // 删除test2.txt文件
    }
    // 仓颉0.53.4版本不支持
    // let dir = file.getParentDirectory() // 文件所在目录
    // 输出dir目录的绝对路径
    // println("目录位置:" + dir.getCanonicalPath()) 
}

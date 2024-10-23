import serialization.serialization.*
import encoding.json.*

// 博客存储管理器
class BlogStoreManager {

    // 博客集合
    var blogs : Blogs 

    // 存储文件路径
    var filename : String


    // 构造函数，需要指定文件存储位置filename
    init(filename : String) {
        this.filename = filename
        // 读取文件内容
        var str : String = readFile(filename)
        // 如果不存在文件或者文件为空，那么初始化JSON字符串
        if (str == "") {
            str = "{ \"blogs\": [] }"
        }
        // 将文件内容反序列化为博客集合
        blogs = Blogs.deserialize(DataModel.fromJson(JsonValue.fromStr(str.trimAscii())))
        flush()
    }
    // 存储博客
    func putBlog(blog : Blog) {
        blogs.add(blog)
    }

    // 获取博客
    func getBlog(index : Int64) : Blog {
        blogs.get(index)
    }

    // 通过UID获取博客
    func getBlog(uid : String) : Option<Blog> {
        blogs.get(uid)
    }
 
    // 删除博客
    func removeBlog(uid : String) {
        blogs.remove(uid)
    }

    // 将变更写入存储
    func flush() {
        writeFile(filename, blogs.serialize().toJson().toJsonString())
    }
}

import serialization.serialization.*
import encoding.json.*
import std.collection.*

// 博客集合封装类（用于序列化和反序列化）
class Blogs <: Serializable<Blogs> {
    // 博客集合
    private var blogs : ArrayList<Blog>
    // 构造函数，创建空的博客集合封装类
    init() {
        blogs = ArrayList<Blog>()
    }
    // 构造函数，通过集合类创建
    init(blogs : ArrayList<Blog>) {
        this.blogs = blogs
    }
    // 博客数量
    func size() {
        blogs.size
    }
    // 增加博客
    func add(blog : Blog) {
        blogs.append(blog)
    }
    // 获取指定位置的博客
    func get(index : Int64) : Blog {
        blogs[index]
    }
    // 获取指定UID的博客
    func get(uid : String) : Option<Blog>{
        for (blog in blogs) {
            if (blog.uid == uid) {
                return blog
            }
        }
        return None
    }
    // 删除指定UID的博客
    func remove(uid : String) {
        blogs.removeIf({ blog => blog.uid == uid})
    }

    // 序列化
    public func serialize(): DataModel {
        return DataModelStruct().
                add(field<ArrayList<Blog>>("blogs", blogs))
    }

    // 反序列化
    public static func deserialize(dm: DataModel): Blogs {
        let dms : DataModelStruct = (dm as DataModelStruct).getOrThrow()
        let blogs = ArrayList<Blog>.deserialize(dms.get("blogs"))
        return Blogs(blogs)
    }
}

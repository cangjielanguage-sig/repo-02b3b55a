import serialization.serialization.*
import encoding.json.*
import std.time.*

// 博客类
class Blog <: Serializable<Blog>{
    var uid : String // UID 唯一标识符
    var name : String // 博客名称
    var category : String // 博客分类
    var time : String  // 博客时间
    var content : String // 博客内容

    // 构造函数，用于创建新的博客类
    init(name : String, category : String, time : String, content : String) {
        this.uid = Time.now().toString("yyMMddHHmmss")
        this.name = name 
        this.category = category
        this.content = content
        this.time = time
    }

    // 构造函数，用于反序列化获取已有的博客类
    private init(name : String, category : String, time : String, content : String, uid : String) {
        this.uid = uid
        this.name = name 
        this.category = category
        this.content = content
        this.time = time
    }
    
    // 序列化
    public func serialize(): DataModel {
        return DataModelStruct().
                add(field<String>("uid", uid)).
                add(field<String>("name", name)).
                add(field<String>("category", category)).
                add(field<String>("time",time)).
                add(field<String>("content",content))
    }

    // 反序列化
    public static func deserialize(dm: DataModel): Blog {
        let dms : DataModelStruct = (dm as DataModelStruct).getOrThrow()
        let uid = String.deserialize(dms.get("uid"))
        let name = String.deserialize(dms.get("name"))
        let category = String.deserialize(dms.get("category"))
        let time = String.deserialize(dms.get("time"))
        let content = String.deserialize(dms.get("content"))
        return Blog(name, category, time, content, uid)
    }
}

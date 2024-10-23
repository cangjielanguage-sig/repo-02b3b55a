import serialization.serialization.*
import encoding.json.*

class Person <: Serializable<Person>{
    var name : String // 姓名
    var isBoy : Bool // 是否为男孩
    var age : Option<Int64> = None // 年龄

    init(name : String, isBoy : Bool) {
        this.name = name 
        this.isBoy = isBoy
    }
    init(name : String, isBoy : Bool, age : Int64) {
        this.name = name 
        this.isBoy = isBoy
        this.age = age
    }

    // 序列化
    public func serialize(): DataModel {
        return DataModelStruct().
                add(field<String>("name", name)).
                add(field<Bool>("isBoy", isBoy)).
                add(field<Option<Int64>>("age",age))
    }

    // 反序列化
    public static func deserialize(dm: DataModel): Person {
        // 获取DataModelStruct对象
        let dms : DataModelStruct = (dm as DataModelStruct).getOrThrow()
        // 获取DataModelStruct对象中的属性
        let name = String.deserialize(dms.get("name"))
        let isBoy = Bool.deserialize(dms.get("isBoy"))
        let age = Option<Int64>.deserialize(dms.get("age"))
        // 构造Person对象
        let person = match (age) {
            case Some(v) => Person(name, isBoy, v)
            case None => Person(name, isBoy)
        }
        return person
    }
}

main() {
    // 序列化并输出序列化后的字符串
    let str = Person("董昱", true, 30).serialize().toJson().toJsonString()
    println(str)
    
    // 将str字符串反序列化为对象，并输出对象信息
    let person = Person.deserialize(DataModel.fromJson(JsonValue.fromStr(str)))
    println("name : ${person.name}, isBoy : ${person.isBoy}, age : ${person.age ?? -1}")
}

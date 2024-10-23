class Person {
    var name : String // 姓名
    var age : Int8 // 年龄

    static var typeInfo = "Person" // 静态成员变量

    // 静态成员函数，输出Person类的类型信息
    static func printType() {
        println("This class type is ${typeInfo}.")
    }
    
    init(name : String, age : Int8) {
        this.name = name
        this.age = age
    }

    // 输出对象信息，使用了typeInfo静态成员变量
    func toString() : String {
        let strAge = if (this.age < 0) { "未知" } else { "${this.age}" }
        return typeInfo + " [ 姓名:${this.name} 年龄:${strAge} ]"
    }

}

main() {
    var zhangsan = Person("张三", 20) 
    println("Person类型 : ${Person.typeInfo}")
    Person.printType()
    println(zhangsan.toString())
}

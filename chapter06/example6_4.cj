class Person {
    var name : String // 姓名
    var age : Int8 // 年龄

    init() {
        name = "未命名"
        age = -1
    }

    init(name : String, age : Int8) {
        this.name = name
        this.age = age
    }

}

main() {
    // 通过默认的init构造函数创建对象anonymous
    var anonymous = Person() 
    println("anonymous 姓名:${anonymous.name} 年龄:${anonymous.age}")
    // 通过含2个参数的init构造函数创建对象zhangsan
    var zhangsan = Person("张三", 20) 
    println("zhangsan 姓名:${zhangsan.name} 年龄:${zhangsan.age}")

}

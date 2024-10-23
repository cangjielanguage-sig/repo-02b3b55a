class Person {
    // 成员变量name和age
    var name : String = "董昱" // 姓名
    var age : Int8 = 30 // 年龄

    // 成员函数eat()和sleep()
    func eat() {
        println("吃饭!")
    }

    func sleep() {
        println("睡觉!")
    }

}

main() {
    // 创建Person类的对象zhangsan
    var zhangsan = Person() 
    // 对zhangsan对象成员变量name赋值为“张三”
    zhangsan.name = "张三" 
    // 对zhangsan对象成员变量age赋值为20
    zhangsan.age = 20 
    // 输出zhangsan对象的成员变量
    println("姓名: ${zhangsan.name} 年龄：${zhangsan.age}") 
    // 使用zhangsan对象的成员函数eat
    zhangsan.eat() 
}

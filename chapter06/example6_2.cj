class Person {
    var name : String = "董昱" // 姓名
    var age : Int8 = 30 // 年龄

    // 输出对象信息
    func toString() : String {
        let strAge = if (this.age < 0) { "未知" } else { "${this.age}" }
        return "姓名:${this.name} 年龄:${strAge}"
    }

    func eat() {
        println(this.name + "吃饭!")
    }

    func sleep() {
        println(this.name + "睡觉!")
    }
}

main() {
    var zhangsan = Person() 
    zhangsan.name = "张三" 
    zhangsan.age = 20 
    println("输出zhangsan对象信息: ${zhangsan.toString()}")
    zhangsan.eat() 
    zhangsan.sleep() 
}

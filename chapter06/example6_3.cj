class Person {
    var name : String = "董昱" // 姓名
    var age : Int8 = 30 // 年龄

    // 输出对象信息
    func toString() : String {
        let strAge = if (this.age < 0) { "未知" } else { "${this.age}" }
        return "姓名:${this.name} 年龄:${strAge}"
    }
    // 做饭（米饭和肉）
    func makeFood() : String {
        return "米饭、肉"
    }
    // 吃饭（现做现吃）
    func eat() {
        let food = makeFood() // 做饭
        println(name + "吃" + food + "!") 
    }
    // 吃饭（吃现成的食物），food参数为现成的食物。
    func eat(food : String) {
        println(name + "吃" + food + "!")
    }

    func sleep() {
        println(this.name + "睡觉!")
    }
    
}

main() { 
    var zhangsan = Person() 
    zhangsan.name = "张三" 
    zhangsan.age = 20 
    zhangsan.eat() // 张三做饭后吃饭
    zhangsan.eat("面包") // 张三吃面包
}

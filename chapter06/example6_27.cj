interface Flyable {
    func fly(): Unit // 抽象函数fly
}

class Bird <: Flyable { // 鸟Brid，实现Flyable接口
    public func fly(): Unit {  // 抽象函数fly的具体实现，输出“Bird flying”
        println("Bird flying") 
    }
}

class Bat <: Flyable { // 蝙蝠Bat，实现Flyable接口
    public func fly(): Unit { // 抽象函数fly的具体实现，输出“Bat flying”
        println("Bat flying")
    }
}

class Airplane <: Flyable { // 飞机Airplane，实现Flyable接口
    public func fly(): Unit { // 抽象函数fly的具体实现，输出“Airplane flying”
        println("Airplane flying")
    }
}

// 调用Flyable接口对象的fly抽象函数
func gofly(item: Flyable): Unit {
    item.fly()
}

main() {
    let bird = Bird()
    let bat = Bat()
    let airplane = Airplane()
    gofly(bird)
    gofly(bat)
    gofly(airplane)
}

// 哺乳动物Mammal类
open class Mammal {
    public open func speak() {
        println("哺乳动物叫!")
    }
}

// 猫Cat类
class Cat <: Mammal { 
    public override func speak() {
        println("喵喵喵!")
    }
}
// 狗Dog类
class Dog <: Mammal { 
    public override func speak() {
        println("汪汪汪!")
    }
}
// 羊Sheep类
class Sheep <: Mammal { 
    public override func speak() {
        println("咩咩咩!")
    }
}

main() {
    let dog : Mammal = Dog() // 狗
    dog.speak() // 狗叫
    let cat : Mammal = Cat() // 猫
    cat.speak() // 猫叫
    let sheep : Mammal = Sheep() // 羊
    sheep.speak() // 羊叫
}

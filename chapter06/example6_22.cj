// 哺乳动物Mammal抽象类
abstract class Mammal {
    public func speak() : Unit // 无返回值的函数需要声明其返回类型为Unit
}

// 狗Dog类
class Dog <: Mammal{ 
    public func speak() {
        println("汪汪汪!")
    }
}
// 猫Cat类
class Cat <: Mammal{ 
    public func speak() {
        println("喵喵喵!")
    }
}
// 羊Sheep类
class Sheep <: Mammal{ 
    public func speak() {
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

// 哺乳动物Mammal类
open class Mammal {
    public open func speak() {
        println("哺乳动物叫!")
    }
}
// 狗Dog类
class Dog <: Mammal {
    public override func speak() {
        println("汪汪汪!")
    }
}

main() {
    let dog : Dog = Dog() // 狗
    let mammal : Mammal = dog // 将dog对象向上转型为mammal对象
    mammal.speak()
}

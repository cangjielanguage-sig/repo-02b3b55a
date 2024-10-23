// 哺乳动物Mammal类
open class Mammal {
    public open func move() {
        println("哺乳动物移动!")
    }
}

// 狗Dog类
class Dog <: Mammal { 
    public override func move() {
        println("狗移动!")
    }

    func runAsDog() {
        this.move()
    }

    func runAsMammal() {
        super.move()
    }
}

main() {
    let dog = Dog()
    dog.runAsDog()
    dog.runAsMammal()
}

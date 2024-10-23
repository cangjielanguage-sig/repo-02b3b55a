// 食物类
class Food <: ToString {
    Food(var name : String) {}

    public func toString() {
        name
    }
}

// 动物类
open class Animal {
    func eat(food : String) {
        println("Animal eat " + food)
    }
}

// 狗类
class Dog <: Animal {
    func eat(food : Food) {
        println("Dog eat " + food.toString())
    }
}

main() {
    // Dog类的对象dog
    let dog = Dog()
    dog.eat("meat")
    dog.eat(Food("fish"))

}

open class Food {}
class Fish <: Food {}

open class Animal {
    func eat(fish : Fish) {
        println("Eat fish!")
    }
}

class Dog <: Animal {
    func eat(food : Food) {
        println("Eat food!")
    }
}

main() {
    let dog : Dog = Dog()
    dog.eat(Food())
    dog.eat(Fish())
}

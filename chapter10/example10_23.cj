open class Food {}
class Fish <: Food {}

func eat(fish : Fish) {
    println("Eat fish!")
}

main() {
    func eat(food : Food) {
        println("Eat food!")
    }
    eat(Food())
    eat(Fish())
}

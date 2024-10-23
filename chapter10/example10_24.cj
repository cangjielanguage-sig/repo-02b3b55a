open class Food {}
class Fish <: Food {}


main() {
    func eat(fish : Fish) {
        println("Eat fish!")
    }
    func eat(food : Food) {
        println("Eat food!")
    }
    eat(Food())
    eat(Fish())
}

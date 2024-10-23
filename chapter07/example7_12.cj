interface Flyable {
    func fly() : Unit
} 

struct Bird <: Flyable {
    public func fly() : Unit {
        println("bird fly!")
    }
}

main() {
    let bird = Bird() 
    let flyable : Flyable = bird // 向上转型
    flyable.fly()
}

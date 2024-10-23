interface Flyable {
    func fly(): Unit
}

interface Runnable {
    func run(): Unit
}

interface Movable <: Flyable & Runnable {

}

class Bird <: Movable {
    public func fly() {
        println("Bird flying!")
    }
    public func run() {
        println("Bird running!")
    }
}

main() {
    let bird = Bird()
    bird.fly()
    bird.run()

}

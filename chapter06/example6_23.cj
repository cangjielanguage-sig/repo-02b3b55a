interface Movable {
    func move() : Unit
}

class Rabbit <: Movable {
    public func move() {
        println("rabbit move!")
    }
}

main() {
    let rabbit = Rabbit() // Rabble类的对象rabbit
    rabbit.move()
    let movable : Movable = rabbit // 使用Movable接口操作rabbit对象
    movable.move()
}

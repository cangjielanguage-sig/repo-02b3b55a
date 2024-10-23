interface Flyable {
    func fly() { // fly函数的默认实现
        println("flying!")
    }
    // flyHeight属性的默认实现
    prop flyHeight : Int64 {
        get() {
            200
        }
    }
}

class Bird <: Flyable {
    
}

main() {
    let bird = Bird()
    bird.fly()
    println("飞行高度: ${bird.flyHeight}")

}

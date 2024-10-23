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
    var bird2 = flyable as Bird // brid2为Option<Bird>类型
    match (bird2) {
        case Some(v) => v.fly() // 向下转型成功
        case _ => println("类型转换失败!") // 向下转型失败
    }
}


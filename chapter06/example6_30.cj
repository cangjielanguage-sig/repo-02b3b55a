interface Breaker { // 刹车功能
     func dobreak() : Unit // 刹车
}
// 汽车Car类
class Car {

}
// 通过扩展的方式让Car类实现Breaker接口
extend Car <: Breaker {
    public func dobreak() : Unit {
        println("break the car!")
    }
}


main() {
    var car = Car() // Car类的实例car
    car.dobreak() // 刹车
    
    let breakable : Breaker = car // 使用Breaker接口的方式操作car实例
    breakable.dobreak() // 刹车
}

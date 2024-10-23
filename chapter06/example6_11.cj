// 父类Car
open class Car {
    // 类型信息
    let typeInfo = "Car"
    // 驾驶函数
    func drive() {
        println("drive the car!")
    }
}

// 子类BMW
class BMW <: Car {
    // 继承父类的成员
}

main() {
    var bmw = BMW() // 子类BMW的对象bmw
    bmw.drive()  // 调用父类的方法
    println("bmw类型 : " + bmw.typeInfo) // 访问父类的变量
}

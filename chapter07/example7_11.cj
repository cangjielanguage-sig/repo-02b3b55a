interface Flyable {} // 会飞的
interface Runnable {} // 会跑的

class Bird <: Flyable {} // 鸟Bird类
class Dog <: Runnable {} // 狗Dog类

main() {
    let dog = Dog() // 实例化Dog对象
    match (dog) {
        case a: Flyable => println("It can fly!") 
        case a: Runnable => println("It can run!") 
        case _ => println("Other Type!}\n")
    }
}

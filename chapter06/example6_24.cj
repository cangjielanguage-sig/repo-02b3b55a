interface Movable { // 可移动接口
    func move() : Unit // 移动
}

interface Jumpable { // 可跳跃接口
    func jump() : Unit // 跳跃
}

// 抽象类- 哺乳动物Mammal类
abstract class Mammal { 

}

// 兔子Rabbit类继承于Mammal类，并实现了Movable和Jumpable接口
class Rabbit <: Mammal & Movable & Jumpable{
    public func move() { // 实现移动函数
        println("rabbit move!")
    }

    public func jump() { // 实现跳跃函数
        println("rabbit jump!")
    }
}

main() {
    let rabbit = Rabbit() // 兔子Rabbit类的对象
    rabbit.move() // 兔子移动
    rabbit.jump() // 兔子跳跃
}

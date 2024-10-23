// 哺乳动物Mammal类
open class Mammal {
    func isMammal() {
        println("I am a mammal.")
    }
}

// 狗Dog类
class Dog <: Mammal { 
    func isDog() {
        println("I am a dog.")
    }
}

main() {
    // Dog类型的变量dog
    let dog = Dog()
    dog.isMammal()
    dog.isDog()
    
    // 向上转型:将Dog类型转型为Mammal类型
    let mammal : Mammal = dog 
    mammal.isMammal()
    // mammal.isDog() // 无法执行

    // 向下转型:将Mammal类型转型为Dog类型
    let dogOpt = mammal as Dog
    match (dogOpt) {
        case Some(v) => 
            v.isDog()
        case None => 
            print("向下转型失败\n") 
    }

    // 创建一个Mamnal类型的对象，向下转型为Dog(会失败)
    let mammal2 = Mammal()
    let dogOpt2 = mammal2 as Dog
    match (dogOpt2) {
        case Some(v) => 
            v.isDog()
        case None => 
            print("向下转型失败\n") 
    }
}

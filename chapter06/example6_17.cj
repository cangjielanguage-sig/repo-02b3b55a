// 哺乳动物Mammal类
open class Mammal {
    static func getClassType() {
        println("Class Type : Mammal")
    }

    static mut prop typeInfo : String {
        get() {
            "Mammal"
        }
        set(v) {
            println("Type : " + v)
        }
    }
}

// 狗Dog类
class Dog <: Mammal { 
    redef static func getClassType() {
        println("Class Type : Dog")
    }
    redef static mut prop typeInfo : String {
        get() {
            "Dog"
        }
        set(v) {
            println("Type : " + v)
        }
    }
}

main() {
    Mammal.getClassType() // 调用Mammal中静态成员函数getClassType
    println(Mammal.typeInfo) // 访问Mammal中静态属性typeInfo
    Dog.getClassType() // 调用Dog中重定义的静态成员函数getClassType
    println(Dog.typeInfo) // 访问Dog中重定义的静态属性typeInfo
}

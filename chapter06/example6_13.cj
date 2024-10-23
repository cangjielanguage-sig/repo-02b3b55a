// 动物Animal类
open class Animal {
    public open mut prop typeInfo : String {
        get() {
            "Animal"
        }
        set(v) {
            println("Type : " + v)
        }
    }
}

// 哺乳动物Mammal类
class Mammal <: Animal {
    public override mut prop typeInfo : String {
        get() {
            "Mammal"
        }
        set(v) {
            println("Type : " + v)
        }
    }
}

main() {
    let animal = Animal() // Animal实例
    println(animal.typeInfo) // 输出Animal实例的typeInfo属性
    let mammal = Mammal() // Mammal实例
    println(mammal.typeInfo) // 输出Mammal实例的typeInfo属性
}

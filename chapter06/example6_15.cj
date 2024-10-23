open class Animal { // 父类:动物Animal类
    init() {
        println("Animal")
    }
}

class Mammal <: Animal { // 子类:哺乳动物Mammal类
    init() {
        println("Mammal")
    }
}

main() {
    let mammal = Mammal() // Mammal实例
}

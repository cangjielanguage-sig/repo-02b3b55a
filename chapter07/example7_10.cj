open class Mammal {} // 哺乳动物类
class Dog <: Mammal {} // 狗类

main() {
    let dog : Dog = Dog()
    // 判断dog是否属于Dog
    let res = dog is Dog
    println("dog is Dog ? ${res}")
    // 判断dog是否属于Mammal
    let res2 = dog is Mammal
    println("dog is Mammal ? ${res2}")
    // 判断Int64类型的实例是否属于Dog
    let res3 = 3 is Dog
    println("3 is Dog ? ${res3}")
}

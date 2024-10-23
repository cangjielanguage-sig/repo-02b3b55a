class Person {
    var mName : String // 姓名
    private var mAge : Int8 // 年龄 ，只能从类的内部访问

    init(name : String, age : Int8) {
        this.mName = name
        this.mAge = age
    }

    // age的getter函数
    func getAge() {
        mAge
    }

    // age的setter函数
    func setAge(age : Int8) {
        this.mAge = age
    }
}

main() {
    var dongyu = Person("董昱", 30)
    let age = dongyu.getAge() // 董昱的年龄
    println("董昱的年龄为:${age}")
}

class Person {
    var mName : String // 姓名
    private var mAge : Int8 // 年龄 内部可见
    // 属性age对mAge进行封装
    mut prop age : Int8 {
        get() {
            mAge
        }
        set(v) {
            mAge = v
        }
    }

    init(name : String, age : Int8) {
        this.mName = name
        this.mAge = age
    }
}

main() {
    var dongyu = Person("董昱", 30)
    let age = dongyu.age // 董昱的年龄
    println("董昱的年龄为:${age}")
}

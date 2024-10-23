interface Nameable { // 可命名的

    mut func setName(name : String) : Unit // 设置名称
    func printName() : Unit // 打印名称
}

// 图书Book记录类型
struct Book <: Nameable{

    var name : String // 书名
    var author : String // 作者

    // 构造函数
    init(name : String, author : String) {
        this.name = name
        this.author = author
    }

    public mut func setName(name : String) : Unit {
        this.name = name
    }

    public func printName() : Unit {
        println(this.name)
    }
}

main() {
    let book : Book = Book("仓颉语言程序设计", "董昱")
    let nameable : Nameable = book // 将book转型为Nameable类型
    nameable.setName("仓颉语言编程之旅") // 改名称
    nameable.printName() // 打印名称
    book.printName() // 打印书名
}

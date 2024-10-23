// 接口定义
interface Printable {
    func printInfo() : Unit
}

// 枚举类型实现接口
enum RGBColor <: Printable{
    | Red | Green | Blue
    public func printInfo() : Unit { // 实现接口中的抽象函数printInfo
        println("RGBColor")
    }
}

// 记录类型实现接口
struct Book <: Printable {
    public func printInfo() : Unit { // 实现接口中的抽象函数printInfo
        println("Book")
    }
}

// 基本数据类型实现接口（通过扩展实现接口）
extend Int64 <: Printable {
    public func printInfo() : Unit { // 实现接口中的抽象函数printInfo
        println("Int64")
    }
}

main() {
    // 使用枚举类型的接口函数
    let wt : RGBColor = RGBColor.Red
    wt.printInfo() 
    // 使用记录类型的接口函数
    let book : Book = Book()
    book.printInfo()
    // 使用基本数据类型的接口函数
    let value : Int64 = 20
    value.printInfo()
}

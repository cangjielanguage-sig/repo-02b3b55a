struct Book {
    var name : String
    var author : String
    var publisher : String
    var year : Int32

    static var typeInfo = "Book" // 静态成员变量

    // 静态成员函数，输出Book记录类型信息
    static func printType() {
        println("This struct type is ${typeInfo}")
    }

    init(name : String, author : String, 
            publisher : String, year : Int32) {
        this.name = name
        this.author = author
        this.publisher = publisher
        this.year = year
    }

    func toString() {
        typeInfo + " [ 书名: " + this.name
            + " 作者: " + this.author
            + " 出版社: " + this.publisher
            + " 年份: ${this.year} ]"
    }

}

main() {
    var book = Book("仓颉语言程序设计", "董昱", "清华大学出版社", 2022) 
    println("Book类型 : ${Book.typeInfo}")
    Book.printType() // 输出Book的类型
    println(book.toString()) // 在toString()函数中引用了typeInfo静态成员变量
}

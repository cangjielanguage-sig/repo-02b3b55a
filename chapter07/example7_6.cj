struct Book {
    var name : String
    var author : String

    init(name : String, author : String) {
        this.name = name
        this.author = author
    }
}

main() {
    var book = Book("仓颉语言程序设计", "董昱") 
    var book2 : Book = book // 值类型的赋值，将数据拷贝
    book2.name = "仓颉语言编程之旅"
    println(book.name) // 输出图书的信息
}


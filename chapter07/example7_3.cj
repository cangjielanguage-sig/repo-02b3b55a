struct Book {
    var name : String
    var author : String
    var publisher : String
    var year : Int32

    init(name : String, author : String, 
            publisher : String, year : Int32) {
        this.name = name
        this.author = author
        this.publisher = publisher
        this.year = year
    }

    func toString() {
        "书名: " + this.name
            + " 作者: " + this.author
            + " 出版社: " + this.publisher
            + " 年份: ${this.year}"
    }

    mut func modifyName(name : String) {
        this.name = name
    }
}

main() {
    var book = Book("仓颉语言程序设计", "董昱", "清华大学出版社", 2022) 
    println(book.toString())
    book.modifyName("仓颉语言编程之旅")
    println(book.toString())
}

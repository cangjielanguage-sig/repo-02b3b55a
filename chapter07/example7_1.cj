struct Book {
    var name : String
    var author : String
    var publisher : String
    var year : Int32
    
    init() {
        this.name = "仓颉语言编程之旅"
        this.author = "董昱"
        this.publisher = "清华大学出版社"
        this.year = 2022
    }

    init(name : String, author : String, 
            publisher : String, year : Int32) {
        this.name = name
        this.author = author
        this.publisher = publisher
        this.year = year
    }
}

main() {
    // book1表示《仓颉语言程序设计》
    var book1 : Book = Book() 
    println("book1 : ${book1.name}") // 打印book2的书名
    // book2表示《鸿蒙应用程序开发》
    var book2 : Book = Book("鸿蒙应用程序开发", "董昱", "清华大学出版社", 2021) 
    book2.name = "鸿蒙应用程序开发教程" // 修改book2的书名
    println("book2 : ${book2.name}") // 打印book2的书名
}

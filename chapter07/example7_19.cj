class Test<T> {
    var value : Option<T> = Option<T>.None
    init() { } 
    init(value : T) {
        this.value = value 
    }
    func getValue() : Option<T> {
        return value
    }
}

main() {
    let test = Test<Int64>(20)
    match(test.getValue()) {
        case Some(v) => println("the value is ${v}.")
        case None => println("the value is invalid!")
    }
}

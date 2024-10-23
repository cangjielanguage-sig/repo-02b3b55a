open class Test<T> {
    var t : T
    init(t : T) {
        this.t = t
    }
}

class TestChild<T> <: Test<T> {
    init(t : T) {
        super(t)
    } 
}

main() {
    let test = TestChild<String>("你好,仓颉!")
    println(test.t)
}

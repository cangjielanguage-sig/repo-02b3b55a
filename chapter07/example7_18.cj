interface Processable<T> {
    func process(t : T) : Unit
}

class Int64Processor <: Processable<Int64> {
    public func process(t : Int64) : Unit {
        println("process : ${t}")
    }
}

class Processor<T> <: Processable<T> {
    public func process(t : T) : Unit {
        // TODO : processing method
        println("process")
    }
}

main() {

    let pr1 = Int64Processor()
    pr1.process(20)

    let pr2 = Processor<String>()
    pr2.process("test")
}

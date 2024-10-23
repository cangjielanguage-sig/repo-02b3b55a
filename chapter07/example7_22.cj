class Pair<M, N> <: ToString where M <: ToString, N <: ToString {
    var m : M
    var n : N
    
    init(m : M, n : N) {
        this.m = m
        this.n = n
    }
    
    public func toString() : String {
        "Pair [" + m.toString() + ", " + n.toString() + "]"
    }
}

main() {

    let pair = Pair<Int64, Int64>(20, 10)
    println(pair.toString())
}

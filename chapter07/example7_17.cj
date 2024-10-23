class Pair<M, N>{
    var m : M
    var n : N
    
    init(m : M, n : N) {
        this.m = m
        this.n = n
    }
}

main() {
    let pair = Pair<Int64, Int64>(20, 10)
    println("m : ${pair.m}, n : ${pair.n}")
}


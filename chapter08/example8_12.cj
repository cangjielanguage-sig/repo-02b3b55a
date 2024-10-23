import std.collection.*

main() {
    var buf : ArrayList<Int64>  = ArrayList<Int64>(80) 
    println("当前buf的储备容量: ${buf.capacity()}")
    buf.reserve(120)
    println("当前buf的储备容量: ${buf.capacity()}")
}

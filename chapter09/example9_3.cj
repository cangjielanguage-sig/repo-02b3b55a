import std.collection.ArrayList

main() {
    try{
        let a : ArrayList<Int64> = ArrayList<Int64>(-2, { i => i * 2 + 1})
    } finally {
        println("all done!")
    }
}

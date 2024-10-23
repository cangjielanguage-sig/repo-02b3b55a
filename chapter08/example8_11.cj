import std.collection.*

main() {
    // 定义buf缓冲区，元素为0 1 2 7 8
    var buf : ArrayList<Int64>  = ArrayList<Int64>([0, 1, 2, 7, 8]) 
    // 此时的buf为0 1 2 7 8 
    buf.append(9) // 在buf的末尾追加9
    println("buf : " + buf.toString()) 
    // 此时的buf为0 1 2 7 8 9
    buf.appendAll([10, 11, 12]) // 在buf的末尾追加10 11 12
    println("buf : " + buf.toString()) 
    // 此时的buf为0 1 2 7 8 9 10 11 12
    buf.insert(3, 3) // 在buf索引为3位置插入3
    println("buf : " + buf.toString()) 
    // 此时的buf为0 1 2 3 7 8 9 10 11 12
    buf.insertAll(4, [4, 5, 6]) // 在buf索引为4位置插入4 5 6
    println("buf : " + buf.toString()) 
    // 此时的buf为0 1 2 3 4 5 6 7 8 9 10 11 12
    buf.remove(0) // 删除buf索引为0位置的元素
    println("buf : " + buf.toString())
    // 此时的buf为1 2 3 4 5 6 7 8 9 10 11 12
    // 删除所有偶数元素
    buf.removeIf({ element => if (element % 2 == 0) {true} else {false} }) 
    println("buf : " + buf.toString()) 
    // 此时的buf为1 3 5 7 9 11
    buf.clear()
    println("buf : " + buf.toString()) 
    // 此时的buf为空缓冲区
}

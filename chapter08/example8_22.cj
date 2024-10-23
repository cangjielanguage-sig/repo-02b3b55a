import std.collection.HashSet
  
// 判断hs1和hs2是否相等
func compareHashSets(hs1 : HashSet<Int64>, hs2 : HashSet<Int64>) {
    if (hs1 == hs2) {
        println("HashSet相等!")
    } else {
        println("HashSet不等!")
    }
}

// 主函数
main() {
    let hs1 = HashSet<Int64>([1, 2, 3])
    let hs2 = HashSet<Int64>([1, 2, 3])
    let hs3 = HashSet<Int64>([1, 3, 2])
    let hs4 = HashSet<Int64>([1, 2, 4])
    compareHashSets(hs1, hs2)  // 判断hs1和hs2是否相等。
    compareHashSets(hs1, hs3)  // 判断hs1和hs3是否相等。
    compareHashSets(hs1, hs4)  // 判断hs1和hs4是否相等。
}

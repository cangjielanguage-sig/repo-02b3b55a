// 仓颉0.53.4版本不支持
// 判断列表list1和list2是否相等
func compareLists(list1 : List<Int64>, list2 : List<Int64>) {
    if (list1 == list2) {
        println("列表相等!")
    } else {
        println("列表不等!")
    }
}

// 主函数
main() {
    let list1 = [1, 2, 3]
    let list2 = [1, 2, 3]
    compareLists(list1, list2)  // 判断list1和list2是否相等。
    compareLists(list1, [3, 4, 5])  // 判断list1和[3,4,5]列表是否相等。
}

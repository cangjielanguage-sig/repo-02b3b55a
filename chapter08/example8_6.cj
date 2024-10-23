// 仓颉0.53.4版本不支持
main() {
    var list1 = [1, 2, 3] // 待拼接的列表
    var list2 = [*list1, 4, 5] // 将list1平铺展开作为list2的开头，然后加入4和5两个元素。
    println(list2) // 打印list2列表
}

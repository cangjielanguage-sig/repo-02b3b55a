// 对Array<T>的累积迭代函数
func reduce<T>(list : Array <T>, lbd : (Option<T>, T) -> T) : Option<T> {
    var res : Option<T> = None
    for (element in list) {
        res = lbd(res, element)
    }
    return res
}

main() {
    var list = [1,3,4,8,3,9,0,20,5]
    // 通过累积迭代函数求和
    let res = reduce(list) {
        previous, current => 
            (previous ?? 0) + current
    }
    println("list中元素的和 : " + res.getOrThrow().toString())
}

main() {
    try {
        let a = Option<Int64>.None // a的值为None
        let res = a.getOrThrow() // 抛出NoneValueException异常
    } catch (e : Exception) {
        println(e)
    }
}

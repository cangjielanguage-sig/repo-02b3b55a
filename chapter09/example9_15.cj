main() {
    try {
        let a = Option<Int64>.None // a的值为None
        let res = a.getOrThrow({ => Exception()}) // 抛出Exception异常
    } catch (e : Exception) {
        println(e)
    }
}

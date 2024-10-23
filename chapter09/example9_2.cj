main() {
    try{
        var list = [1, 3, 4]
        // 由于list的最大下标为2，所以此处访问数组越界，抛出异常 
        // 仓颉0.53.4版本将会进行编译时报错，无法正常编译。
        let num = list[3] 
    } catch(e : Exception) { // 捕获所有类型异常
        println(e) // 捕获异常，打印异常结果
    } finally {
        println("all done!")
    }
}

main() {
    try {
        let num = 0
        let res = 7 / num // 被除数是0,所以抛出异常 // 仓颉0.53.4版本将会进行编译时报错，无法正常编译。
    }
    catch(e : ArithmeticException) {
        println(e) // 捕获异常，打印异常结果
    }
}

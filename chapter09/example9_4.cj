import std.collection.HashMap

main() {
    try{
        var hm = HashMap<String, Int64>()
        var res = hm["v1"]  // 键v1不存在，抛出NoneValueException异常
    } 
    catch(e : ArithmeticException) {
        // 捕获ArithmeticException异常
        println("ArithmeticException : " + e.toString()) 
    }
    catch(e : NoneValueException | NegativeArraySizeException) {
        // 捕获NoneValueException和NegativeArraySizeException异常
        println("Exception : " + e.toString()) 
    }
    // catch(e : GetResultTimeOutException) {
    //     // 捕获GetResultTimeOutException异常
    //     println("GetResultTimeOutException : " + e.toString()) 
    // }
    // 仓颉0.53.4版本不支持
    finally {
        println("all done!")
    }
}

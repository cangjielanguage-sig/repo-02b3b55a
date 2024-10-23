import std.collection.HashMap

main() {
    try{
        var hm = HashMap<String, Int64>()
        var res = hm["v1"] // 抛出NoneValueException异常
    } 
    catch(_) {
        println("Exception!") 
    }
}

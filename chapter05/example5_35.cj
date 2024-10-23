import std.convert.* 
  
main() {
    var optValue: ?Bool = Bool.tryParse("true")
    let res = optValue ?? false
    print("转化结果：${res}\n") 
}

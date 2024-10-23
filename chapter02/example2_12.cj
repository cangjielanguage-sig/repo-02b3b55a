main(){
    var a : Int32 = -3 
    var b : UInt32 = UInt32(a) // 仓颉0.53.4版本将会进行编译时报错，无法正常编译。
    print("b = ${b}\n")
}

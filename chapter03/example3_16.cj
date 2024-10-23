main() {
    var value : Bool = false // 定义value的值为false
    match (value) {
        case a: IntNative => print("the type of value is IntNative\n") 
        case a: Int64 => print("the type of value is Int64\n") 
        case a: Int32 => print("the type of value is Int32\n")
        case a: Int16 => print("the type of value is Int16\n")
        case a: Int8 => print("the type of value is Int8\n")
        case a: UIntNative => print("the type of value is UIntNative\n") 
        case a: UInt64 => print("the type of value is UInt64\n") 
        case a: UInt32 => print("the type of value is UInt32\n")
        case a: UInt16 => print("the type of value is UInt16\n")
        case a: UInt8 => print("the type of value is UInt8\n")
        case a: Float32 => print("the type of value is Float32\n")
        case a: Float16 => print("the type of value is Float16\n")
        case a: Bool => print("the type of value is Bool\n")
        case _ => print("Other Type!}\n")
    }
}

class Computable {

    static func isComputable<T>(t : T) : Bool {
        // t是否为有符号整型
        let isInt = t is Int8 || t is Int16 || t is Int32 || t is Int64 || t is IntNative
        // t是否为无符号整型
        let isUInt = t is UInt8 || t is UInt16 || t is UInt32 || t is UInt64 || t is UIntNative
        // t是否为浮点型
        let isFloat = t is Float32 || t is Float64 
        // t是否是可进行数据计算的类型
        isInt || isUInt || isFloat
    }
}

main() {
    // 判断 3.0 是否可计算
    let res = Computable.isComputable(3.0)
    println("浮点型3.0是否可计算 : ${res}")
    // 判断 字符a 是否可计算
    let res2 = Computable.isComputable('a')
    println("字符型a是否可计算 : ${res2}")
}

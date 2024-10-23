

// 返回全局整型变量value的指针
foreign func getInt64Pointer() : CPointer<Int64>
// 传入一个整型指针，并输出这个整型值
foreign func outputInt64Value(pointer : CPointer<Int64>)

main() {
    
    unsafe{ 
        // 获取整型指针
        let pointer = getInt64Pointer()
        // 将整型指针传入C语言的outputInt64Value函数进行处理
        outputInt64Value(pointer) 
    } 

}

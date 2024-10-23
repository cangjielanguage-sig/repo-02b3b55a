

// 输出字符串str
foreign func printlnByC(str : CString) : Unit 

main() {
    // 通过String构造CString
    let str = CString("This is Cangjie CString.")
    // 将CString变量传入C语言函数printlnByC中并打印
    unsafe{ printlnByC(str) } 
}

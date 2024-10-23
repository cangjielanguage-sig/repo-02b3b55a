

// 通过宏将C语言的println函数名称改为printlnByC
@rename["println"]
foreign func printlnByC(str : CString) : Unit 

main() {
    let str = CString("This is Cangjie CString.")
    unsafe{ printlnByC(str) } 
}

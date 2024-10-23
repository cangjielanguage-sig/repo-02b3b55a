main(){
    var a = 1 
    var b = 3 
    var flag : Bool // 运算结果赋值给flag变量
    flag = a == 1 // 关系运算:判断a是否等于1
    print("a == 1 : ${flag}\n")
    flag = a == 2 // 关系运算:判断a是否等于2
    print("a == 2 : ${flag}\n")
    flag = a == 1 || b == 2 // 关系运算和逻辑运算结合:判断a是否等于1或b是否等于2
    print("a == 1 || b == 2 : ${flag}\n") 
    flag = a == 1 && b == 2 // 关系运算和逻辑运算结合:判断是否a等于1且b等于2
    print("a == 1 && b == 2 : ${flag}\n") 
}

main(){
    var a = true // 变量a为ture
    var b = false // 变量b为false
    var c = true // 变量c为ture
    print("test1 : ${a && b && c}\n") // 从左到右依次逐个展开运算 
    print("test2 : ${a && !b && c}\n") // 先计算!b，然后从左到右依次逐个展开运算
    print("test3 : ${a || b || c}\n") // 从左到右依次逐个展开运算
    // 先计算b && c得到结果false，再计算 a || false
    print("test4 : ${a || b && c}\n") 
    // 逻辑异或的实现
    // 先计算!a和!b，然后计算(a || b)和(!a || !b)，最后再计算整体表达式。
    print("test5 : ${(a || b) && (!a || !b)}\n")
 }

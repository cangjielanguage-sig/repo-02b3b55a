main(){
    var value = 101 // value存储数字，初始化值为101
    do {
        if (value % 5 == 0  // 数字value能被5整除
                && value % 3 == 0  // 数字value能被3整除
                && value % 2 == 0){ // 数字value能被2整除
            break // 数字能同时被2、3、5整除
        }
        value ++ // value值加1
    } while (true) // 死循环
    print("value = ${value}\n")
}

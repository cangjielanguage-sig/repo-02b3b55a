main(){
    var value = 1  // 定义value变量初始化值为1
    while (value <= 100) { // 判断value值是否小于等于100
        if (value % 2 != 0 ) { // 如果value不能被2整除
            value ++ // value值加1
            continue // 结束本次循环
        }
        if (value % 3 != 0 ) { // 如果value不能被3整除
            value ++ // value值加1
            continue // 结束本次循环
        }
        print("${value} ") // 程序运行到这里，说明value可以同时被2、3整除
        value ++ // value值加1
    }
    print("\n") // 换行
}

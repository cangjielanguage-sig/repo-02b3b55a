main(){
    for (i in 2..=100) { // 遍历2到100整数值
        var flag = true // flag用于标识是否为质数，默认为ture
        for (j in 2..i) { // 遍历比i小且大于1的数
            if (i % j == 0) { // 判断i能否被j整除
                flag = false // 如果存在i能够被比i小且大于1的数整除，则为合数
            }
        }
        if (flag) {
            print("${i} ") // 如果为质数，打印数值（注意最后的空格）
        }
    }
    print("\n") // 打印换行符
}

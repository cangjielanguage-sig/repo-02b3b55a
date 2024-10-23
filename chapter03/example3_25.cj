main(){
    var sum = 1 // 初始化阶乘值为1
    for(value in 2..=10){ // 遍历数字序列2、3、4、5、6、7、8、9、10
        sum = sum * value // 将sum依次乘序列中的每个值，然后赋值到sum变量本身
    }
    print("sum = ${sum}\n") // 输出阶乘值大小
}

main(){
    var sum = 1
    for(value in 2..=10){ 
        sum *= value // 复合赋值表达式，等同于sum = sum * value表达式
    }
    print("sum = ${sum}\n") 
}

enum RGBColor {
    | Red // 红色
    | Green // 绿色
    | Blue // 蓝色
}
 
main() {
    let c = Green // 定义RGBColor类型变量c，并初始化值为Green
    // 通过match表达式遍历RGBColor的枚举值，根据不同的颜色返回不同的文本
    let cs = match (c) {
        case Red => "Red!\n" // 红色
        case Green => "Green!\n"  // 绿色
        case Blue => "Blue!\n" // 蓝色
    }
    // 输出颜色信息
    print(cs)
}

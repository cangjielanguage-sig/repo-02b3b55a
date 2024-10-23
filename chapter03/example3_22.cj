enum ShirtModel {
    // 构造器参数用于表示衬衫的尺寸大小，如37、43等。
    | White(Int64) // 白色
    | Black(Int64) // 黑色
    | Gray(Int64) // 灰色
}

main() {
    // 40号灰色衬衫
    let model1 = Gray(40) 
    // 42号黑色衬衫
    let model2 = Black(42) 
}

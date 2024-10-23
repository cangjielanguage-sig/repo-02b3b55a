main() {
    var isGoodWeather = true // 是否为好天气
    var isBusy = true // 是否忙于工作
    match (isGoodWeather) {
        case isBusy =>  // 对于仓颉0.53.4版本进行了语法调整，不再支持true if ( isBusy )的用法。
            print("忙于工作，不能出去玩\n") 
        case true => 
            print("可以出去玩\n") 
        case false => 
            print("天气不好，不能出去玩\n")
        case _ => () // ()为Unit类型的值
    }
}

// 星期枚举类型
enum WeekEnum  <: ToString {
    Sun | Mon | Tue | Wed | Thu | Fri | Sat | Unknown

    public func toString() {
        match(this) {
            case Sun => "星期日"
            case Mon => "星期一"
            case Tue => "星期二"
            case Wed => "星期三"
            case Thu => "星期四"
            case Fri => "星期五"
            case Sat => "星期六"
            case _ => "未知"
        }
    }
}

// 星期类
class Week {
    operator func ()(index : Int64) : WeekEnum {
        match(index) {
            case 1 => WeekEnum.Mon // 星期一
            case 2 => WeekEnum.Tue // 星期二
            case 3 => WeekEnum.Wed // 星期三
            case 4 => WeekEnum.Thu // 星期四
            case 5 => WeekEnum.Fri // 星期五
            case 6 => WeekEnum.Sat // 星期六
            case 7 => WeekEnum.Sun // 星期日
            case _ => WeekEnum.Unknown // 未知
        }
    }
}

main() {
    // 星期对象
    let week = Week()
    // 星期三
    println(week(3).toString())
    // 星期日
    println(week(7).toString())
    // 未知
    println(week(-1).toString())
}

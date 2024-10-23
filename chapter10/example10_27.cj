// 二维坐标点
class Point2D <: ToString  {
    
    // 主构造函数，其中x和y是坐标点的坐标
    Point2D(var x : Int64, var y : Int64) {
    }

    // 重载负号操作符（-），x和y坐标均取相反数
    operator func -() : Point2D {
        Point2D(-this.x, -this.y)
    }

    // 重载加法操作符（+），x和y坐标分别为2个坐标点的x和y坐标的和
    operator func +(point : Point2D) : Point2D {
        Point2D(this.x + point.x, this.y + point.y)
    }

    // 重载减法操作符（-），x和y坐标分别为2个坐标点的x和y坐标的差
    operator func -(point : Point2D) : Point2D {
        Point2D(this.x - point.x, this.y - point.y)
    }

    // 转字符串
    public func toString() {
        "(${x}, ${y})"
    }
}

main() {
    // 创建p1和p2两个坐标点
    let p1 = Point2D(2, 4)
    let p2 = Point2D(1, 3)
    // 负号操作符
    let p3 = -p1
    println("p3坐标点: " + p3.toString())
    // 加法操作符
    let p4 = p1 + p2
    println("p4坐标点: " + p4.toString())
    // 减法操作符
    let p5 = p1 - p2
    println("p5坐标点: " + p5.toString())

}

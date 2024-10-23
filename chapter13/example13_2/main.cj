

// Point2D记录
@c
struct Point2D {
    var x : Int64
    var y : Int64
    init (x: Int64, y: Int64) {
        this.x = x
        this.y = y
    }
}
// 两个Point2D类型相加
foreign func add(p1: Point2D, p2: Point2D) : Point2D

main() {
    let p1 = Point2D(20, 30)
    let p2 = Point2D(5, 8)
    let res = unsafe{ add(p1, p2) }
    println("res x : ${res.x}, y : ${res.y}")

}

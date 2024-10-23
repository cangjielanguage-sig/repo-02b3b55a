// 圆
class Circle {
    // 主构造函数
    Circle(var radius : UInt64) {
    }
    // 重载==操作符，判断两个圆是否相等
    operator func ==(circle : Circle) : Bool {
        this.radius == circle.radius
    } 
    // 重载!=操作符，判断两个圆是否不等
    operator func !=(circle : Circle) : Bool {
        this.radius != circle.radius
    } 
}

main() {
    // 创建3个圆对象
    let circle1 = Circle(20)
    let circle2 = Circle(20)
    let circle3 = Circle(25)
    // 判断circle1和circle2是否相等
    if (circle1 == circle2) {
        println("circle1和circle2相等!")
    } else {
        println("circle1和circle2不等!")
    }
    // 判断circle2和circle3是否相等
    if (circle2 != circle3) {
        println("circle2和circle3不等!")
    } else {
        println("circle2和circle3相等!")
    }
}

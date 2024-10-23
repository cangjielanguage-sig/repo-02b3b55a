/*
    通过圆的半径计算圆的周长和面积
    董昱 2021年9月28日
*/
main(){
    // 定义圆周率π的值
    let PI = 3.1415926
    // 定义圆的半径，单位cm
    var radius : Float64 = 10.0
    // 打印圆的半径
    print("圆的半径: ${radius} cm\n")
    // 计算圆的周长，并赋值给perimeter变量
    var perimeter: Float64 = 2.0 * PI * radius
    // 打印圆的周长
    print("圆的周长: ${perimeter} cm\n")
    // 计算圆的面积，并赋值给area变量
    var area : Float64 = PI * radius * radius
    // 打印圆的面积
    print("圆的面积: ${area} cm^2\n")
}

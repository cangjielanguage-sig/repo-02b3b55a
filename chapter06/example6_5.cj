// 自行车类
class Bicycle {
    static let sNumCycle = 2 // 轮子数量为2
    static let sNumFrontFork = 1 // 前叉数量为1

    var mSize : Int8 // 尺寸
    var mColor : String // 颜色
 
    // 构造函数
    init(size : Int8, color : String) {
        this.mSize = size
        this.mColor = color
    }

    // 获取自行车发明人
    static func getOriginator() {
        return "德莱斯"
    }

    // 骑行
    func ride() {
        println("骑行")
    }

    // 维修
    func repair() {
        println("维修")
    }
}

main() {

    // 对静态成员的访问
    println("自行车轮子数量: ${Bicycle.sNumCycle}")
    println("自行车前叉数量: ${Bicycle.sNumFrontFork}")
    println("自行车发明人: ${Bicycle.getOriginator()}")

    // 对实例成员的访问
    var bike1 = Bicycle(23, "红色")
    println("bike1的尺寸: ${bike1.mSize}")
    println("bike1的颜色: " + bike1.mColor)
    bike1.ride()
    bike1.repair()
   
}

// 核酸检测枚举类型
enum NucleicAcidTest {
    | Negative // 阴性 
    | Positive // 阳性
    | Untested // 未测试

    // 类型描述输出函数
    func myType() { 
        // 输出类型名称
        println("NucleicAcidTest")        
    }
}
 
main() {
    // 定义枚举类型NucleicAcidTest的变量nat
    let nat = Negative
    nat.myType() // 调用nat变量的成员函数myType()
}

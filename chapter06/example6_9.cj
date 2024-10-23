class Road {
    private static var sName : String = "Road"
    // 属性age对mAge进行封装
    static mut prop Name : String {
        get() {
            sName
        }
        set(v) {
            sName = v
        }
    }
}

main() {
    println(Road.Name) // 访问Road类的静态成员属性Name
}

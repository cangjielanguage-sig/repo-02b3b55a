import std.sync.*

main() : Unit {
    // 定义原子类型AtomicInt64，初始化其数值为2
    let atomicValue = AtomicInt64(2)
    // 获取原子类型的值
    let value = atomicValue.load()
    println("原子类型的值:${value}")
    // 设置原子类型的值
    atomicValue.store(10)
    println("原子类型的值:${atomicValue.load()}")
    // 交换原子类型的值
    let valueBefore = atomicValue.swap(20)
    println("原子类型交换前的值:${valueBefore}")
    println("原子类型交换后的值:${atomicValue.load()}")
    // 比较交换原子类型的值
    if ( atomicValue.compareAndSwap(20, 30)) {
        println("交换成功!原子类型的值:${atomicValue.load()}")
    } else {
        println("交换失败!")
    }
    atomicValue.fetchAdd(1) // atomicValue加1
    println("atomicValue加1: ${atomicValue.load()}")
    atomicValue.fetchSub(1) // atomicValue减1
    println("atomicValue减1: ${atomicValue.load()}")
    atomicValue.fetchOr(0B1001) // atomicValue或运算 11110 | 1001
    println("atomicValue或运算: ${atomicValue.load()}")
}

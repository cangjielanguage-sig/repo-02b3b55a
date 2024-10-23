// 迭代器
class AlphaBateIterator <: Iterator<AlphaBate> {
    // 索引
    var index = -1
    // 迭代下一个对象
    public func next(): Option<AlphaBate> {
        index ++
        if (index < 26) {
            
            return AlphaBate(Rune.fromUtf8([65 + UInt8(index)], 0)[0])
        } else {
            return None
        }
    }

}

// 字母表类
class AlphaBate <: Iterable<AlphaBate> & ToString {
    // 字母字符，默认为A
    private var char : Rune = 'A'

    // 默认构造器
    private init() { }

    // 获取默认构造器的对象
    static func default() : AlphaBate {
        return AlphaBate()
    }

    // 通过字母字符创建字母表类
    init(char : Rune) {
        this.char = char
    }

    // 获取迭代器
    public func iterator(): Iterator<AlphaBate> {
        return AlphaBateIterator()
    }

    // 转字符串
    public func toString() {
        return char.toString()
    }
}

main() {
    // 通过for in结构遍历大写拉丁字母
    for (letter in AlphaBate.default()) {
        print(letter.toString() + " ")
    }
    println("")
}

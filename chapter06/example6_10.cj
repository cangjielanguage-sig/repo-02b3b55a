class Square {
    private var mLength : Float64 // 边长

    init(length : Float64) {
        this.mLength = length
    }

    // border属性对mBorder进行封装
    mut prop length : Float64 {
        get() {
            mLength
        }
        set(v) {
            mLength = v
        }
    }
    // perimeter属性表示周长
    mut prop perimeter : Float64 {
        get() {
            mLength * 4.0
        }
        set(v) {
            mLength = v / 4.0
        }
    }
}

main() {
    var sq = Square(20.0) // 边长为20的正方形
    println("正方形边长:${sq.length}")
    println("正方形周长:${sq.perimeter}")
    sq.perimeter = 40.0 // 设置正方形的周长为40
    println("正方形边长:${sq.length}")
    println("正方形周长:${sq.perimeter}")
}

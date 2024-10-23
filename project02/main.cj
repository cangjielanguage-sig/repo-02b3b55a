
import std.collection.*
import std.format.*
import std.random.*

// 无需按下回车键，获取一个字符 
foreign func clearScreen() : Unit
// 清屏
foreign func getChar() : UInt8

// 棋盘数组 ： 2048棋盘中各个格子的值
var grids : Array<Array<UInt64>> = Array<Array<UInt64>>(4, { i => [0,0,0,0]})

var count = 0

// 刷新棋盘显示
func freshDisplay() : Unit {
    // 1. 清屏
    unsafe{ clearScreen() }

    // 2. 显示标题和总操作次数
    println("━━━━━━2048小游戏━━━━━")
    println("操作次数：${count}") 

    // 3. 显示棋盘
    // 显示棋盘顶部的横向网格线
    println("┏━━━━┳━━━━┳━━━━┳━━━━┓")
    // 遍历棋盘数组的每一行
    for (i in 0..grids.size) {
        // rowgrids为第i行的格子数值数组
        let rowgrids = grids[i]
        // 将第i行的格子数值依次显示出来
        for(grid in rowgrids) {
            print("┃") // 纵向网格线
            if (grid == 0) {
                // 如果数值为0（表示空格子），那么输出4个空格
                print("    ") 
            } else {
                // 输出4个字符长度的数字
                print(grid.format("4")) 
            }
        }
        println("┃") // 纵向网格线
        // 除了最后一行以外，显示棋盘横向网格线
        if (i != 3) {
            println("┣━━━━╋━━━━╋━━━━╋━━━━┫")
        }
    }
    // 显示棋盘底部的横向网格线
    println("┗━━━━┻━━━━┻━━━━┻━━━━┛")

    // 4. 显示游戏说明
    println("游戏说明：")
    println("w - 上; s - 下; a - 左; d - 右; q - 退出")
}


// 在棋盘数组中空白位置（数值为0的格子）随机插入数值为value（默认为2）的格子
func insertGridRandomly(value! : UInt64 = 2) : Unit {
    // 棋盘数组中0的数值个数
    var zeroCount : UInt64 = 0
    // 棋盘数组中0的位置，元组第一个值表示行号，第二个值表示列号
    var indexes = ArrayList<(Int64, Int64)>()
    // 遍历棋盘数组
    for (i in 0..grids.size) {
        // 第i行的数值数组
        let arr = grids[i]
        // 遍历第i行的数组值
        for (j in 0..arr.size) {
            // 第i行第j列的数值
            let value = arr[j]
            // 判断第i行第j列的数值是否为0，统计个数并记录其位置
            if (value == 0) { 
                zeroCount ++ // 统计个数
                indexes.append( (i, j )) // 记录位置
            }
        }
    }
    // 如果没有为0的数组，无法插入数据
    if (zeroCount == 0) {
        return 
    }
    // 随机生成一个数值为0的位置，并将其改为数值2
    
    let location = Int64(Random().nextUInt64(zeroCount))

    let locationRow = indexes.get(location).getOrThrow()[0] // 行号
    let locationCol = indexes.get(location).getOrThrow()[1] // 列号
    grids[locationRow][locationCol] = value // 设值为2或4

}

// 实现行（列）的数组移动操作，并合并相同的数
func moveGrids(arr : Array<UInt64>) : Array<UInt64> {
    // 实现相同的数的合并
    for (i in 0..arr.size) {
        // base为前网格值
        var base = arr[i]
        // 遍历前网格值向后的所有的值
        for(j in (i + 1)..arr.size) {
            // value为后网格值
            let value = arr[j] 
            if (value == 0) { 
                // 如果value为0，那么让base对比数组中下一个位置的数值
                continue
            }
            if (base == 0 && value != 0) {
                arr[i] = value
                base = value
                arr[j] = 0
                continue
                // 这里还不能break，要对比后面有没有相同的数
            }
            // 如果base和value相等，那么合并
            if (base != 0 && base == value) {
                arr[i] = base * 2
                arr[j] = 0
                break
            } else {
                // 遇到base和value不相等的情况，break
                break
            }
        }
    }
    return arr
}
// 判断棋盘中是否已经含有2048格子
func is2048Existed() : Bool {
    for (arr in grids) {
        for (value in arr) {
            if (value == 2048) {
                return true
            }
        }
    }
    return false
}

// 判断棋盘数组中的格子是否全部被占满
func isGridsFull() : Bool {
    var isFull = true
    for (arr in grids) {
        for (value in arr) {
            if (value == 0) {
                isFull = false
            }
        }
    }
    isFull
}


main() : Unit{
    // 在棋盘数组中随机位置加入2个数值
    insertGridRandomly()
    insertGridRandomly()
    // 初始化棋盘显示
    freshDisplay()

    // 通过死循环来读取用户键盘敲入的字符
    while(true){
        // 通过FFI调用C语言函数，获取用户键盘敲入的字符
        let chr = unsafe{ getChar() } 
        // 之前棋盘数组的hashCode
        let hashCode = grids.hashCode()
        match (chr) {
            // 向上
            case 'w' => 
                for (i in 0..grids.size) {
                    // 遍历棋盘数组的每一列，从上到下构造用于移动的数组
                    var arr = Array(4, { j : Int64 => grids[j][i] })
                    // 移动数组
                    arr = moveGrids(arr)
                    // 将移动后的数组从上到下依次放入到原来的列中
                    for (j in 0..arr.size) {
                        grids[j][i] = arr[j]
                    }
                }
            // 向下
            case 's' => 
                for (i in 0..grids.size) {
                    // 遍历棋盘数组的每一列，从下到上构造用于移动的数组
                    var arr = Array(4, { j : Int64 => grids[3 - j][i] })
                    // 移动数组
                    arr = moveGrids(arr)
                    // 将移动后的数组从下到上依次放入到原来的列中
                    for ( j in 0..arr.size) {
                        grids[arr.size - 1 - j][i] = arr[j]
                    }
                }
            // 向左
            case 'a' => 
                for (i in 0..grids.size) {
                    // 遍历棋盘数组的每一行，移动数组并放入原来的行中
                    grids[i] = moveGrids(grids[i])
                }
            // 向右
            case 'd' => 
                for (i in 0..grids.size) {
                    // 遍历棋盘数组的每一行，反转并移动数组，然后再次反转后放入原来的行中
                    grids[i].reverse()
                    grids[i] = moveGrids(grids[i])
                    grids[i].reverse()
                }
            // 退出程序
            case 'q' => 
                println(" - 程序退出!")
                break
            // 过滤其他无效按键
            case _ => 
                freshDisplay()
                continue
        }
        
        if (is2048Existed()) {
            freshDisplay()
            println(" - 玩家胜利!")
            break
        }

        if (isGridsFull()) {
            // 如果棋盘数组中无数值为0的位置，游戏结束
            println(" - 玩家失败!")
            break
        }

        // 数组无变化，滑动操作无效
        if (grids.hashCode() == hashCode) {
            freshDisplay()
            continue
        }
        
        var value = Random().nextUInt64(10) // 范围为0到9
        value = if (value > 1) { 2 } else { 4 }
        insertGridRandomly(value : value)
        
        // 游戏操作次数自增1
        count ++
        // 刷新棋盘显示
        freshDisplay()
    }
}

// 为Array<T>添加hashCode函数
extend Array<UInt64> where T <: ToString {
    func hashCode(): Int64 {
        var res = 0
        for (ele in this) {
            let str = ele.toString()
            res = res * 31 + str.hashCode()
        }
        return res
    }
}


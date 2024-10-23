macro package macro_definition
import std.ast.*

// 获取函数左大括号{所在Tokens的位置，如果未找到返回-1.
func firstLeftBraceIndex(args : Tokens) : Int64 {
    var res = -1
    for (index in 0..args.size) {
        let token = args.get(index)
        if (token.kind == TokenKind.LCURL) {
            res = index
            break
        }
    }
    res
}

// 定义宏：在函数调用时打印函数调用的次数
external macro showlog(args : Tokens) : Tokens {
    // 解析函数声明
    let decl = ParseDecl(args)
    if (decl.isFuncDecl()) {
        let funcDecl : FuncDecl = decl.asFuncDecl()
        // 函数名称
        let identifier = funcDecl.getIdentifier()
        // 函数左大括号{所在Tokens的位置
        let firstLeftBraceIndex = firstLeftBraceIndex(args)
        // 创建返回的Tokens对象
        var res = Tokens() + quote ( 
            // 函数调用次数计数器
            var count = 0 
        )
        // 遍历原来的函数Tokens，并添加到新的Tokens中
        for (index in 0..args.size) {
            res = res + args[index]
            // 在函数{的后方，添加打印函数调用次数代码
            if (index == firstLeftBraceIndex) {
                res = res + quote ( 
                    count ++
                    println("函数test()调用次数 : ${count}.") 
                )
            }
        }
        return res
    }
    // 不是函数声明，原样返回Tokens
    return args
}

import std.ast.*

main() : Unit {

    // 使用ParseDecl解析声明
    let tokens = quote ( private func test(a : Int64, b : Float32) : Unit { println("hello,cangjie!") } )
    println("声明 : " + tokens.toString())
    let decl = ParseDecl(tokens)
    // 将声明向下转型为函数声明
    if (decl.isFuncDecl()) {
        let funcDecl : FuncDecl = decl.asFuncDecl()
        let modifiers = funcDecl.getModifiers() // 函数修饰
        let keyword = funcDecl.getKeyword() // 关键字
        let identifier = funcDecl.getIdentifier() // 标识符（函数名称）
        let paramlist = funcDecl.getParamList() // 参数列表
        let type_ = funcDecl.getType() // 返回类型
        let body = funcDecl.getBody() // 函数体
        let isOperatorFunc = funcDecl.isOperatorFunc() // 是否为操作符函数
        modifiers.toString()

        println(" - 1 - 函数修饰 : " + modifiers.toString())
        println(" - 2 - 关键字 : "); 
        keyword.dump()
        println(" - 3 - 标识符 : "); 
        identifier.dump()
        // 遍历参数列表
        println(" - 4 - 参数列表 : "); 
        for (param in paramlist.getParams()) {
            param.getIdentifier().dump() // 参数名
        }
        println(" - 5 - 返回值类型 : " + type_.toTokens().toString())
        println(" - 6 - 函数体 : " + body.toTokens().toString())
        if (isOperatorFunc) {
            println(" - 7 - 函数为操作符函数!")
        } else {
            println(" - 7 - 函数为普通函数!")
        }

    }
}

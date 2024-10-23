import std.ast.*

main() : Unit {

    // 1. 使用ParseExpr解析表达式
    let tokens = quote ( a = 2 )
    println("表达式 : " + tokens.toString())
    let expr = ParseExpr(tokens)
    // 将表达式向下转型为赋值表达式
    if (expr.isAssignExpr()) {
        let assignExpr : AssignExpr = expr.asAssignExpr()
        let left = assignExpr.getLeftValue()
        println("赋值表达式左侧 : " + left.toTokens().toString())
        let right = assignExpr.getRightExpr()
        println("赋值表达式右侧 : " + right.toTokens().toString())
    }

    // 2. 使用具体解析函数解析表达式
    let tokens2 = quote ( 2 + 3 )
    println("表达式 : " + tokens2.toString())
    let expr2 = ParseBinaryExpr(tokens2)
    let left = expr2.getLeftExpr()
    println("二元表达式左侧 : " + left.toTokens().toString())
    if (expr2.getOperatorKind() == TokenKind.ADD ) {
        println("二元表达式操作符 : + ")    
    }
    let right = expr2.getRightExpr()
    println("二元表达式右侧 : " + right.toTokens().toString())

}

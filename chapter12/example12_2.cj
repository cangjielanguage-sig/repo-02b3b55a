import std.ast.*

main() {
    
    // 创建Tokens
    var tokens = Tokens()
    // 在Tokens后追加 3
    tokens = tokens + Token(INTEGER_LITERAL, "3")
    // Tokens2表示 + 4
    var tokens2 = Tokens() + Token(ADD) +Token(INTEGER_LITERAL, "4")
    // 在Tokens后追加 + 4，变成3 + 4
    tokens = tokens + tokens2
    // 输出tokens信息
    tokens.dump()
    // 将tokens转换为字符串并输出
    println("词法单元序列内容 : " + tokens.toString())

}

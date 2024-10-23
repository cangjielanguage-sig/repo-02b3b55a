import std.ast.*

main() {
    // 加法运算符
    var token = Token(TokenKind.ADD)
    // 表达式
    var tokens = quote( 1 + 2 + 3 ) 
    // 通过quote和插值生成Tokens
    var resTokens = quote( var value = 2 $token ( $(tokens) ) )
    println("插值结果 : " + resTokens.toString())

}

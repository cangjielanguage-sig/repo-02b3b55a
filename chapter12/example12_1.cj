import std.ast.*

main() {
    // token为ILLEGAL类型（不合法）的Token
    let token = Token() 
    println("token信息如下:")
token.dump()

    // token2为ADD类型（加法操作符）的Token
    let token2 = Token(ADD) 
    println("token2信息如下:")
token2.dump()

    // token3为BOOL_LITERAL类型（布尔类型字面量）的Token
    let token3 = Token(BOOL_LITERAL, "true")
    println("token3信息如下:")
    token3.dump()
    
    // 判断token3是否为布尔类型的字面量true
    if (token3 == Token(BOOL_LITERAL, "true")) {
        println("token3为布尔类型的字面量true")
    } else {
        println("token3不为布尔类型的字面量true")
    }
}

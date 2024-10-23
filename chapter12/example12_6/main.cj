macro package macro_definition

import std.ast.*

// 求相反数
external macro abs(args : Tokens) : Tokens {
    Token(TokenKind.SUB) + args
}

// 自增1
external macro increasement(args : Tokens) : Tokens {
    args + quote( + 1)
}

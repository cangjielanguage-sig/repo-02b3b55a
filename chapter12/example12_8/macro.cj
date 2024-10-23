macro package macro_definition

import std.ast.*

// 加法
external macro add(attrs : Tokens, args : Tokens) : Tokens {
    args + quote( + ) + attrs
}

// 为声明添加修饰
external macro decoration(attrs : Tokens, args : Tokens) : Tokens {
    attrs + args
}

func when(flag : Bool, lbd : () -> Unit) {
    if (flag) { 
        lbd() 
    }
}

main() {
    // 当flag为true时，执行Lambda表达式!
    when (true) {
        println("执行Lambda表达式!")
    }
    // 当flag为false时，不执行Lambda表达式!
    when (false) {
        println("执行Lambda表达式!")
    }
}


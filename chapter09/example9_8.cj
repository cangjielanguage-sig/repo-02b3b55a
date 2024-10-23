func gamma() {
    throw Exception()
}

func beta() {
    gamma()
}

func alpha() {
    beta()
}

main() {
    try {
        alpha() 
    } catch(e : Exception) {
        e.printStackTrace() // 打印异常堆栈
    }
}

func repeat(times : UInt64, lbd : () -> Unit) {
    for (i in 0..times) {
        lbd()
    }
} 

main() {
    repeat(3) {
        println("重要的事情说三遍!")
    }

}


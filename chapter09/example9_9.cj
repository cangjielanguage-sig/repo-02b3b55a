class CustomException <: Exception {

}

main() {
    try{
        throw CustomException()
    } catch(e : Exception) {
        println(e)
    } 
}

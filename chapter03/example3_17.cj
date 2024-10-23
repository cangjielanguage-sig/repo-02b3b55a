main() {
    var value = 0
    match {
        case value < 0 => 
            print("the value less than 0\n") 
        case value > 0 => 
            print("the value more than 0\n")
        case _ => 
            print("the value is equal 0\n")
    }
}

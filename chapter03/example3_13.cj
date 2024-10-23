main() {
    var value = 88
    match (value) {
        case 0 => 
            print("the value is 0\n") 
        case 1 => 
            print("the value is 1\n")
        case n => 
            print("the value is ${n}\n")
    }
}

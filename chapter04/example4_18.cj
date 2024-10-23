main() {
    var res1 = addNumbers(3, b : 6, c : 7)  
    print("res1 : ${res1}\n")
}

func addNumbers(a : Int64, b! : Int64, c! : Int64 = 0): Int64  { 
    return a + b + c
} 

func addNumbers(a : Int64, b! : Int64) : Int64 { 
    return a + b 
} 

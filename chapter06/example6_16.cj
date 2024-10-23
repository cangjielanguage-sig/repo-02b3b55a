open class Animal {
    init (name : String) {
        println("Animal : " + name)
    }
}

class Mammal <: Animal {
    init (name : String) {
        super(name)
        println("Mammal : " + name)
    }
}

main() {
    let mammal = Mammal("jerry") 
}

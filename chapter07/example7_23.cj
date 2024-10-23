abstract class Pet {
    public func eat() : Unit
}

class Dog <: Pet{
    public func eat() : Unit {
        println("dog eat!")
    }
}

class Cat <: Pet{
    public func eat() : Unit {
        println("cat eat!")
    }
}

class PetKeeper<T> where T <: Pet {
    let pet : T
    init(pet : T) {
        this.pet = pet
    }
    func feed() {
        println("start feed!")
        pet.eat()
    }
}

main() {
    let dog = Dog()
    let petkeeper = PetKeeper<Dog>(dog)
    petkeeper.feed()
}

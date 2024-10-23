
import macro_definition.*

@decoration[open]
class Animal { }

class Dog <: Animal { }


main() {
    println(@add[10](20))
}

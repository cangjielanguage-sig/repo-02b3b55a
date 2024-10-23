main(){
    var ate : Bool = true  // 吃饭：true代表了吃完
    var slept : Bool = false // 睡觉：false代表了没有睡觉
    print("吃完饭了么? ${ate}\n")
    print("没吃完饭么? ${!ate}\n")
    print("吃完饭且睡完觉了么? ${ate && slept}\n")
    print("吃完饭或睡完觉? ${ate || slept}\n")
}

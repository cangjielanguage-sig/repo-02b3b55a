main(){
    var score : Int32 = 77 
    let res = match {
        case score >= 90 =>
            "成绩优秀\n"
        case score >= 80 =>
            "成绩良好\n"
        case score >= 60 =>
            "成绩合格\n"
        case _ =>
            "成绩不合格\n"
    }
    print(res)
}

main(){
    var score : Int32 = 77 
    let res = if (score >= 90){ 
        "成绩优秀\n"
    } else if (score >= 80) {
        "成绩良好\n"
    } else if (score >= 60) {
        "成绩合格\n"
    } else {
       "成绩不合格\n"
    }
    print(res)
}

import std.regex.*

main() {
    // 创建正则表达式对象
    let regex = Regex("b(i|u)g")
    // 通过正则表达式创建匹配器
    let str = "A big black bear sat on a big black bug!"
    let matcher = regex.matcher(str)
    // 通过匹配器进行模式匹配，获得获得匹配结果
    let resOpt = matcher.findAll()
    // 对结果进行处理
    match (resOpt){
        case Some(res)=> // 匹配成功
            for (matchData in res) {
                let p = matchData.matchPosition()
                println("匹配字符:" 
                    + matchData.matchStr() 
                    + " 匹配位置: ${p.start} ~ ${p.end}")
            }
            
        case None => println("匹配失败!") // 匹配失败
    }
}

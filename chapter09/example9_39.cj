import std.regex.*

main() {
	// 创建正则表达式对象
	let regex = Regex("^[A-Za-z][A-Za-z0-9_]*$")
	// 通过匹配器进行模式匹配，获得获得匹配结果
	let matchData = regex.matches("value")
	// 对结果进行处理
	match (matchData){
		case Some(r)=> println("匹配成功 : " + r.matchStr()) // 匹配成功
		case None => println("匹配失败!") // 匹配失败
	}
} 

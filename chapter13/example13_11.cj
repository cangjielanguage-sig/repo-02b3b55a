import std.time.*

main() : Unit {
	// 转换当前时间为指定格式的字符串
	println(DateTime.now().toString("yyyy/MM/dd HH:mm:ss ZZZZ"))
	// 将指定格式的字符串转换为时间对象
	let time = DateTime.parse("2017/08/22 22:49:30", "yyyy/MM/dd HH:mm:ss")
	println(time)

}

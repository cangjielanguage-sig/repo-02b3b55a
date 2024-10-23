main() {
	addTwoNumber(a : 3) // 不传递b的实参，参数b会使用默认值3
	addTwoNumber(a : 2, b : 1) // 传递b的实参，参数b为6
}

// 相加函数，参数a和b分别为加数和被加数
func addTwoNumber(a! : Int64, b! : Int64 = 3) { 
	var res = a + b
	print("${a}和${b}的相加结果为:${res}\n")  
}

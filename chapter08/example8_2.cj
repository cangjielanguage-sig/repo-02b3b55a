main() {
    let list = [2.3, 7.8, 5.6]
    let ele_1 = list.get(1)
    match (ele_1) {
        case Some(v) => 
            print("list中索引为1的元素:${v}\n")
        case None =>  
            print("索引1越界\n") 
    }
}   

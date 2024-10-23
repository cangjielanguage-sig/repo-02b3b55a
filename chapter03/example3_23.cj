enum Sex {
    | Male | Female
    | Male(Int64) | Female(Int64)
}

main() {
    let sex = Sex.Male(22) // 22岁男性
    match (sex) {
        case Male => print("男性\n")
        case Male(age) => print("${age}岁男性\n")
        case Female => print("女性\n")
        case Female(age) => print("${age}岁女性\n")
    }
}

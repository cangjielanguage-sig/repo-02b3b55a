package Client

import std.io.*
import std.socket.*
import std.console.*

// 服务器地址
let ipaddr : String = "127.0.0.1"

// 服务器端口号
let port : UInt16 = 5678

// 用户名
var username : String = "佚名"

main() : Unit {

    // 当用户进入群聊时，输入用户名
    println("欢迎您加入群聊，请输入用户名:")
    let oUsername = Console.stdIn.readln()
    match (oUsername) {
        case Some(v) => 
            username = v.trimAscii()
        case None => 
            println("用户名输入错误，程序退出!")
            return
    }

    // 创建Socket对象
    let socket = TcpSocket(ipaddr, port) 

    // 开始Socket连接
    socket.connect()

    // 接收数据线程
    let futReceive = spawn {
        while(true) {
            try {
                // 从服务器读取数据
                let data = Array<UInt8>(100, { v => 0 }) 
                let res = socket.read(data) 
                // 如果读取不到服务器的数据，那么说明服务器或Socket连接出现问题
                if (res == 0) {
                    println("服务器或Socket连接出现问题!")
                    socket.close()
                    break
                }
                // 打印从服务器读取的数据
                println(String.fromUtf8(data)) 
            } catch (e : Exception) {
                println("接收数据线程异常 : " + e.toString())
                socket.close()
                break
            }
        }
    }
    
    // 发送数据线程
    let futSend = spawn {
        while(true) {
            try {
                // 向服务器写入数据
                let oStr = Console.stdIn.readln()
                let str = oStr.getOrThrow()
                // 发送数据时带上用户名
                let byteArrayStream = ByteArrayStream()
                let stringWriter = StringWriter(byteArrayStream)
                stringWriter.write(username + ": " + str)
                stringWriter.flush()
                
                let res = socket.write(byteArrayStream.readToEnd())

            } catch (e : Exception) {
                println("发送数据线程异常 : " + e.toString())
                socket.close()
                break
            }
        }
    }
    // 保活接收数据线程和发送数据线程
    futReceive.get()
    futSend.get()
    // 程序退出时，关闭Socket连接
    socket.close()
} 

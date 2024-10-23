package Server

import std.io.*
import std.socket.*
import std.console.*
import std.collection.*


// 已经连接的Socket集合
var sockets : ArrayList<TcpSocket> = ArrayList<TcpSocket>()

// 服务器端口号
let port : UInt16 = 5678

main() : Unit {

    // 创建TCP连接的SocketServer
    let socketServer = TcpServerSocket(bindAt : port)

    socketServer.bind()

    while (true) {  
        // 通过accept函数等待Socket连接，一旦连接加入到Socket集合中，并创建新的线程
        let socket = socketServer.accept()
        sockets.append(socket)
        println("用户上线!当前用户数量:${sockets.size}")

        // 用于处理单个Socket的线程
        spawn {
            while (true) {
                // 每次收到来自某个Socket的数据，那么将数据转发到其他Socket。
                try {
                    // 从服务器读取数据
                    let data = Array<UInt8>(100, { v => 0 }) 
                    let res = socket.read(data)
                    // 如果读取不到客户端的数据，那么说明客户端或Socket连接出现问题
                    if (res == 0) {
                        // 在Socket集合中删除当前Socket
                        sockets.removeIf({ s => socket.remoteAddress == s.remoteAddress})
                        socket.close()
                        println("用户下线!当前用户数量:${sockets.size}")
                        break
                    } 
                    // 打印从客户端读取的数据
                    println("接收并转发数据 : " + String.fromUtf8(data)) 

                    // 将Socket获取的数据转发到其他Socket中
                    for (s in sockets) {
                        // 不转发到当前Socket
                        if (s.remoteAddress == socket.remoteAddress) {
                            continue
                        }
                        let res = s.write(data)
                    }
                } catch(e : Exception) {
                    println("用户下线!当前用户数量:${sockets.size}")
                    sockets.removeIf({ s => socket.remoteAddress == s.remoteAddress})
                    socket.close()
                    break
                }
            }
        }

    }
    // 当程序关闭，关闭SocketServer和Socket集合中的Socket
    for (s in sockets) {
        s.close()
    }
    socketServer.close()    

}

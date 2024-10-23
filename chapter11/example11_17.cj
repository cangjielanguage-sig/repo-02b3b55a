
import std.socket.*
import std.io.*

main() : Unit {
    // 创建端口号为5678的TCP连接的SocketServer
    let socketServer = TcpServerSocket(bindAt : 5678)
    // 获取Socket对象，等待连接
    let socket = socketServer.accept()
    try {
        // 向服务器写入数据
        let byteArrayStream = ByteArrayStream()
        let stringWriter = StringWriter(byteArrayStream)
        stringWriter.write("This is from Cangjie program.\n")
        stringWriter.flush()

        let res = socket.write(byteArrayStream.readToEnd())
        // 判断写入是否成功
        println("写入字节数:${res}.")
        // 读取数据用的字节数组
        let data = Array<UInt8>(100, { v => 0 }) 
        // 从服务器读取数据
        socket.read(data) 
        // 打印从服务器读取的数据
        println(String.fromUtf8(data)) 

    }
    catch(e : Exception) {
        println(e)
    }
    finally {
        // 关闭Socket连接
        socket.close()
        // 关闭SocketServer
        socketServer.close()    
    }
}

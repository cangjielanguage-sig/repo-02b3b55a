import serialization.serialization.*
import encoding.json.*
import std.collection.*
import std.time.*
import std.io.*
import net.http.*
import std.convert.*

// 管理器
let manager = BlogStoreManager("./blogs.json")

main() {

    // 创建Server对象，开始服务
    let server = ServerBuilder()
                        .addr("0.0.0.0")
                        .port(8080)
                        .readTimeout(10 * Duration.second) // 请求超时时间10秒
                        .writeTimeout(10 * Duration.second) // 响应超时时间10秒
                        .build()


    // 新增博客页面
    server.distributor.register("/newblog", FuncHandler({ httpContext =>

        // 以流的方式输出页面内容
        var str = readFile("./web/newblog.html")

        httpContext.responseBuilder.header("content-type", "text/html;charset=utf-8")
        httpContext.responseBuilder.status(200)
        httpContext.responseBuilder.body(str)
    }))
    
    // 博客列表页面
    server.distributor.register("/blogs", FuncHandler({ httpContext =>
        // 将博客列表内容转换为HTML字符串
        var outputStr = ""
        for (i in 0..manager.blogs.size()) {
            let blog = manager.getBlog(i)
            let template = "<div><span class=\"slabel\">${blog.category}</span> <a href=\"./blog?uid=${blog.uid}\">${blog.name}</a><span>${blog.time}</span></div>"
            outputStr = outputStr + template
        }
        // 以流的方式输出页面内容
        var str = readFile("./web/blogs.html")
        str = str.replace("#{blogs}", outputStr)

        httpContext.responseBuilder.header("content-type", "text/html;charset=utf-8")
        httpContext.responseBuilder.status(200)
        httpContext.responseBuilder.body(str)
    }))
        
   // 博客详情页面
    server.distributor.register("/blog", FuncHandler({ httpContext =>
    
        // 获取博客的UID
        let uid = Int64.tryParse(httpContext.request.form.get("uid") ?? "") ?? 0

        // 通过UID获取博客内容
        let blog = manager.getBlog(uid)
        // 将博客内容转换为HTML字符串
        let mainStr = """
            		<div class=\"title\">${blog.name}</div>
                    <div class=\"subtitle\">
                        <div class=\"slabel\">${blog.category}</div> 
                        <span class=\"desc\">&nbsp;</span>
                        <span class=\"time\">${blog.time}</span>
                    </div>
                    <div class=\"content\" id=\"content\">${blog.content}</div>
                    </div>
        """

        // 以流的方式输出页面内容
        var str = readFile("./web/blog.html")
        str = str.replace("#{blogs}", mainStr)

        httpContext.responseBuilder.header("content-type", "text/html;charset=utf-8")
        httpContext.responseBuilder.status(200)
        httpContext.responseBuilder.body(str)
    }))
    // 各种资源
    server.distributor.register("/blog", FuncHandler({ httpContext =>
    
        // 获取博客的UID
        let path = httpContext.request.form.get("path") ?? ""
        let pathArr = path.split('.')
        let exname = pathArr[pathArr.size - 1]
        if(exname == "png" || exname == "ico") {
            httpContext.responseBuilder.header("content-type", "application/octet-stream")
        }
        if(exname == "css") {
            httpContext.responseBuilder.header("content-type", "text/css;charset:utf-8;")
        }
        if(exname == "js") {
            httpContext.responseBuilder.header("content-type", "text/javascript;charset:utf-8;")
        }
        let subPath = path.replace("/source/", "") // 相对目录

        httpContext.responseBuilder.header("content-type", "text/html;charset=utf-8")
        httpContext.responseBuilder.status(200)
        httpContext.responseBuilder.body(readFile("./web/" + subPath))
    }))



    // 直接访问根路径则跳转到博客列表界面
    server.distributor.register(".", FuncHandler({ httpContext =>
        httpContext.responseBuilder.header("content-type", "text/html;charset=utf-8")
        httpContext.responseBuilder.status(200)
        httpContext.responseBuilder.body("<script>window.location.href='./blogs'</script>")
    }))
    server.serve()

    return 0

}


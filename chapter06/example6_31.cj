interface Camera { // 相机接口
    func capturePhoto() : Unit // 拍照
    func structVideo() : Unit // 录像
}

// 可见光相机
class CameraVisible <: Camera {
    public func capturePhoto() {
        println("可见光相机拍照!")
    }
    
    public func structVideo() {
        println("可见光相机录像!")
    }
}

// 近红外相机
class CameraIR <: Camera {
    public func capturePhoto() {
        println("近红外相机拍照!")
    }
    
    public func structVideo() {
        println("近红外相机录像!")
    }
}

// 无人机
class Drone {
    var mCamera : Camera // 相机

    init() {
        mCamera = CameraVisible() // 默认为可见光相机
    }
    // 拍照
    func capturePhoto() { 
        mCamera.capturePhoto()
    }
    // 设置相机
    func setCamera(camera : Camera) {
        mCamera = camera
    }
}

main() {
    let drone = Drone() 
    drone.capturePhoto()
    drone.setCamera(CameraIR())
    drone.capturePhoto()
}

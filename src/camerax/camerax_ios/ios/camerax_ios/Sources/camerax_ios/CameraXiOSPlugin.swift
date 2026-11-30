import Flutter
import UIKit

public class CameraXiOSPlugin: NSObject, FlutterPlugin {
    private var registrar: CameraXPigeonProxyApiRegistrar?
    
    private init(messenger: FlutterBinaryMessenger) {
        let delegate = CameraXDelegate()
        self.registrar = CameraXPigeonProxyApiRegistrar(binaryMessenger: messenger, apiDelegate: delegate)
        self.registrar!.setUp()
    }
    
    public static func register(with registrar: FlutterPluginRegistrar) {
        let messenger = registrar.messenger()
        let instance = CameraXiOSPlugin(messenger: messenger)
        let viewFactory = ViewFactory(instanceManager: instance.registrar!.instanceManager)
        let viewTypeId = "camerax.zeekr.dev/PreviewView"
        registrar.register(viewFactory, withId: viewTypeId)
        registrar.publish(instance)
    }
    
    public func detachFromEngine(for registrar: any FlutterPluginRegistrar) {
        self.registrar!.ignoreCallsToDart = true
        self.registrar!.tearDown()
        self.registrar = nil
    }
}

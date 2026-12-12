import Flutter
import UIKit
import VisionKit

/// Bridges Flutter to VisionKit's document camera (iOS 13+).
///
/// Channel `com.vhs.freepdfscanner/scanner`, method `startScan`:
/// - success: list of JPEG file paths, one per page, in scan order
/// - user cancelled: empty list
/// - failure: FlutterError (`unsupported`, `busy`, `no_view_controller`, `scan_failed`)
///
/// NOTE: written on Windows, not yet compiled or run on a Mac/iPhone.
final class ScannerChannel: NSObject, VNDocumentCameraViewControllerDelegate {
  static let channelName = "com.vhs.freepdfscanner/scanner"
  private static let jpegQuality: CGFloat = 0.9

  private var pendingResult: FlutterResult?

  func register(with messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: ScannerChannel.channelName, binaryMessenger: messenger)
    channel.setMethodCallHandler { [weak self] call, result in
      guard call.method == "startScan" else {
        result(FlutterMethodNotImplemented)
        return
      }
      self?.startScan(result: result)
    }
  }

  private func startScan(result: @escaping FlutterResult) {
    guard pendingResult == nil else {
      result(FlutterError(code: "busy", message: "A scan is already in progress", details: nil))
      return
    }
    guard VNDocumentCameraViewController.isSupported else {
      result(FlutterError(code: "unsupported", message: "Document scanning is not supported on this device", details: nil))
      return
    }
    guard let presenter = ScannerChannel.topViewController() else {
      result(FlutterError(code: "no_view_controller", message: "No view controller to present the scanner", details: nil))
      return
    }
    pendingResult = result
    let scanner = VNDocumentCameraViewController()
    scanner.delegate = self
    presenter.present(scanner, animated: true)
  }

  private func finish(_ value: Any?) {
    let result = pendingResult
    pendingResult = nil
    result?(value)
  }

  // MARK: VNDocumentCameraViewControllerDelegate

  func documentCameraViewController(
    _ controller: VNDocumentCameraViewController,
    didFinishWith scan: VNDocumentCameraScan
  ) {
    controller.dismiss(animated: true)
    // Encode off the main thread: a 50-page scan is a lot of JPEG work.
    DispatchQueue.global(qos: .userInitiated).async {
      do {
        let dir = FileManager.default.temporaryDirectory
          .appendingPathComponent("scan_\(UUID().uuidString)", isDirectory: true)
        try FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        var paths: [String] = []
        for index in 0..<scan.pageCount {
          guard let data = scan.imageOfPage(at: index).jpegData(compressionQuality: ScannerChannel.jpegQuality) else {
            throw NSError(domain: "ScannerChannel", code: 1,
                          userInfo: [NSLocalizedDescriptionKey: "Could not encode page \(index + 1)"])
          }
          let url = dir.appendingPathComponent(String(format: "page_%03d.jpg", index + 1))
          try data.write(to: url, options: .atomic)
          paths.append(url.path)
        }
        DispatchQueue.main.async { self.finish(paths) }
      } catch {
        DispatchQueue.main.async {
          self.finish(FlutterError(code: "scan_failed", message: error.localizedDescription, details: nil))
        }
      }
    }
  }

  func documentCameraViewControllerDidCancel(_ controller: VNDocumentCameraViewController) {
    controller.dismiss(animated: true)
    finish([String]())
  }

  func documentCameraViewController(
    _ controller: VNDocumentCameraViewController,
    didFailWithError error: Error
  ) {
    controller.dismiss(animated: true)
    finish(FlutterError(code: "scan_failed", message: error.localizedDescription, details: nil))
  }

  // MARK: Helpers

  private static func topViewController() -> UIViewController? {
    let window = UIApplication.shared.connectedScenes
      .compactMap { $0 as? UIWindowScene }
      .flatMap { $0.windows }
      .first { $0.isKeyWindow }
    var top = window?.rootViewController
    while let presented = top?.presentedViewController {
      top = presented
    }
    return top
  }
}

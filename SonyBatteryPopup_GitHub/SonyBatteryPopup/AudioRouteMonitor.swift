import Foundation
import AVFAudio

@MainActor
final class AudioRouteMonitor: ObservableObject {
    @Published private(set) var outputName = "Žádná sluchátka"
    @Published private(set) var isConnected = false

    private let session = AVAudioSession.sharedInstance()
    private var observer: NSObjectProtocol?

    init() {
        observer = NotificationCenter.default.addObserver(
            forName: AVAudioSession.routeChangeNotification,
            object: session,
            queue: .main
        ) { [weak self] _ in
            Task { @MainActor in self?.refreshRoute() }
        }
        configureSession()
        refreshRoute()
    }

    func refreshRoute() {
        let outputs = session.currentRoute.outputs
        let headphone = outputs.first {
            $0.portType == .bluetoothA2DP ||
            $0.portType == .bluetoothHFP ||
            $0.portType == .bluetoothLE ||
            $0.portType == .headphones
        }

        if let headphone {
            outputName = headphone.portName
            isConnected = true
        } else {
            outputName = "Žádná sluchátka"
            isConnected = false
        }
    }

    private func configureSession() {
        do {
            try session.setCategory(.playback, mode: .default, options: [.mixWithOthers])
            try session.setActive(true)
        } catch {
            // The screen remains usable even if route monitoring can't be activated.
        }
    }

    deinit {
        if let observer {
            NotificationCenter.default.removeObserver(observer)
        }
    }
}

import CoreAudio
import Foundation

final class MicInputListener {
  private let queue = DispatchQueue(label: "dotfiles.sketchybar.mic-listener")
  private var deviceID = AudioDeviceID(0)
  private var deviceAddresses: [AudioObjectPropertyAddress] = []

  private lazy var deviceListener: AudioObjectPropertyListenerBlock = { [weak self] _, _ in
    self?.triggerSketchyBar()
  }

  private lazy var defaultDeviceListener: AudioObjectPropertyListenerBlock = { [weak self] _, _ in
    self?.queue.async {
      self?.attachToDefaultInput()
      self?.triggerSketchyBar()
    }
  }

  func start() {
    var address = AudioObjectPropertyAddress(
      mSelector: kAudioHardwarePropertyDefaultInputDevice,
      mScope: kAudioObjectPropertyScopeGlobal,
      mElement: kAudioObjectPropertyElementMain
    )

    AudioObjectAddPropertyListenerBlock(
      AudioObjectID(kAudioObjectSystemObject),
      &address,
      queue,
      defaultDeviceListener
    )

    queue.sync {
      attachToDefaultInput()
    }

    dispatchMain()
  }

  private func attachToDefaultInput() {
    var address = AudioObjectPropertyAddress(
      mSelector: kAudioHardwarePropertyDefaultInputDevice,
      mScope: kAudioObjectPropertyScopeGlobal,
      mElement: kAudioObjectPropertyElementMain
    )
    var nextDevice = AudioDeviceID(0)
    var size = UInt32(MemoryLayout<AudioDeviceID>.size)

    guard AudioObjectGetPropertyData(
      AudioObjectID(kAudioObjectSystemObject),
      &address,
      0,
      nil,
      &size,
      &nextDevice
    ) == noErr else {
      return
    }

    guard nextDevice != 0, nextDevice != deviceID else {
      return
    }

    removeDeviceListeners()
    deviceID = nextDevice

    for selector in [kAudioDevicePropertyVolumeScalar, kAudioDevicePropertyMute] {
      var deviceAddress = AudioObjectPropertyAddress(
        mSelector: selector,
        mScope: kAudioObjectPropertyScopeInput,
        mElement: kAudioObjectPropertyElementMain
      )

      guard AudioObjectHasProperty(deviceID, &deviceAddress) else {
        continue
      }

      deviceAddresses.append(deviceAddress)
      AudioObjectAddPropertyListenerBlock(deviceID, &deviceAddresses[deviceAddresses.count - 1], queue, deviceListener)
    }
  }

  private func removeDeviceListeners() {
    guard deviceID != 0 else {
      return
    }

    for address in deviceAddresses {
      var address = address
      AudioObjectRemovePropertyListenerBlock(deviceID, &address, queue, deviceListener)
    }
    deviceAddresses.removeAll()
  }

  // Both bars listen for this event: the main bar owns the menu bar item, the
  // sketchybar-hud instance owns the island overlay. Either may be absent.
  private static let binaryDirectories = ["/opt/homebrew/bin", "/usr/local/bin"]
  private static let targets = ["sketchybar", "sketchybar-hud"]

  private func triggerSketchyBar() {
    for target in MicInputListener.targets {
      let candidates = MicInputListener.binaryDirectories.map { "\($0)/\(target)" }
      guard let executable = candidates.first(where: {
        FileManager.default.isExecutableFile(atPath: $0)
      }) else {
        continue
      }

      let process = Process()
      process.executableURL = URL(fileURLWithPath: executable)
      process.arguments = ["--trigger", "mic_input_volume_change"]
      try? process.run()
    }
  }
}

MicInputListener().start()

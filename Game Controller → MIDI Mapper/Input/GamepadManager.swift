import Foundation
import GameController
import CoreMIDI

/// GamepadManager
/// Manages gamepad input and translates button presses to MIDI events
final class GamepadManager {

    var onMIDIEvent: ((UInt8, UInt8, UInt8) -> Void)? // note, velocity, channel

    init() {
        NotificationCenter.default.addObserver(self, selector: #selector(controllerConnected), name: .GCControllerDidConnect, object: nil)
        GCController.startWirelessControllerDiscovery(completionHandler: nil)
    }

    @objc private func controllerConnected(notification: Notification) {
        guard let controller = notification.object as? GCController else { return }
        controller.extendedGamepad?.valueChangedHandler = { [weak self] gamepad, element in
            self?.handleInput(gamepad: gamepad, element: element)
        }
    }

    private func handleInput(gamepad: GCExtendedGamepad, element: GCControllerElement) {
        // Example mapping: Button A -> MIDI note 60
        if let buttonA = element as? GCControllerButtonInput, buttonA == gamepad.buttonA, buttonA.isPressed {
            onMIDIEvent?(60, 127, 0)
        }
        // Add other buttons mapping as needed
    }
}

# Game Controller → MIDI Mapper

A Swift-based application that maps game controller input to MIDI messages, allowing you to trigger MIDI notes and control music software using your gamepad.

---

## Features

- Detects game controllers via GameController framework
- Maps button presses to MIDI note messages
- Sends MIDI output using CoreMIDI
- SwiftUI interface for controlling and monitoring MIDI signals
- Utilities for parsing and formatting MIDI data

---

## Project Structure

```
Game Controller → MIDI Mapper/
├── MIDI/
│   └── MIDIManager.swift       # Handles MIDI output
├── Input/
│   └── GamepadManager.swift    # Maps gamepad input to MIDI events
├── Views/
│   └── GamepadControlView.swift # SwiftUI interface for testing and controlling MIDI
└── Utilities/
    └── MIDIParser.swift        # Utilities for parsing and formatting MIDI messages
```

---

## Usage

### 1. Initialize Gamepad Manager and MIDI Manager
```swift
let gamepadManager = GamepadManager()
let midiManager = MIDIManager()
```

### 2. Map Gamepad Events to MIDI
```swift
gamepadManager.onMIDIEvent = { note, velocity, channel in
    midiManager.sendNote(note: note, velocity: velocity, channel: channel)
}
```

### 3. Use SwiftUI Controller View
```swift
GamepadControlView()
```

### 4. Parse MIDI Bytes
```swift
let bytes: [UInt8] = [0x90, 0x3C, 0x64]
print(MIDIParser.bytesToHex(bytes))    // "90 3C 64"
print(MIDIParser.bytesToBinary(bytes)) // "10010000 00111100 01100100"
```

---

## Roadmap

- Add configurable button-to-note mappings
- Multi-gamepad support
- Visual indicators for active notes
- Record and playback MIDI sequences triggered by the gamepad

---

## License

MIT License

Map your gamepad to MIDI messages for live performance and music creation in Swift.

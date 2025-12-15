

import Foundation

/// MIDIParser
/// Utilities for parsing and formatting MIDI data for the Game Controller → MIDI Mapper project
struct MIDIParser {

    /// Converts an array of MIDI bytes into a hexadecimal string
    static func bytesToHex(_ bytes: [UInt8]) -> String {
        return bytes.map { String(format: "%02X", $0) }.joined(separator: " ")
    }

    /// Converts an array of MIDI bytes into a binary string
    static func bytesToBinary(_ bytes: [UInt8]) -> String {
        return bytes.map { String($0, radix: 2).leftPadded(to: 8) }.joined(separator: " ")
    }
}

public extension String {
    /// Pads the string on the left with zeros to a specified length
    func leftPadded(to length: Int) -> String {
        let padCount = max(0, length - self.count)
        return String(repeating: "0", count: padCount) + self
    }
}

// Example usage
let midiBytes: [UInt8] = [0x90, 0x3C, 0x64]
print(MIDIParser.bytesToHex(midiBytes))    // "90 3C 64"
print(MIDIParser.bytesToBinary(midiBytes)) // "10010000 00111100 01100100"
import Foundation
import CoreMIDI

/// MIDIManager
/// Handles MIDI output for the Game Controller → MIDI Mapper project
final class MIDIManager {

    private var midiClient = MIDIClientRef()
    private var outputPort = MIDIPortRef()

    init(clientName: String = "GamepadMIDIClient") {
        MIDIClientCreate(clientName as CFString, nil, nil, &midiClient)
        MIDIOutputPortCreate(midiClient, "OutputPort" as CFString, &outputPort)
    }

    /// Send a MIDI note message
    func sendNote(note: UInt8, velocity: UInt8, channel: UInt8) {
        var packet = MIDIPacket()
        packet.timeStamp = 0
        packet.length = 3
        packet.data.0 = 0x90 | channel
        packet.data.1 = note
        packet.data.2 = velocity

        var packetList = MIDIPacketList(numPackets: 1, packet: packet)
        let destination = MIDIGetDestination(0)
        MIDISend(outputPort, destination, &packetList)
    }
}

// Example usage
let midiManager = MIDIManager()
midiManager.sendNote(note: 60, velocity: 127, channel: 0)

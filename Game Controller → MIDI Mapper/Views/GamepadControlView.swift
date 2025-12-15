import SwiftUI

struct GamepadControlView: View {

    private let gamepadManager = GamepadManager()
    private let midiManager = MIDIManager()

    var body: some View {
        VStack(spacing: 20) {
            Text("Gamepad MIDI Controller")
                .font(.largeTitle)
                .bold()
                .padding()

            Text("Press buttons on your gamepad to send MIDI notes.")
                .padding()

            Spacer()
        }
        .onAppear {
            gamepadManager.onMIDIEvent = { note, velocity, channel in
                midiManager.sendNote(note: note, velocity: velocity, channel: channel)
            }
        }
    }
}

struct GamepadControlView_Previews: PreviewProvider {
    static var previews: some View {
        GamepadControlView()
    }
}

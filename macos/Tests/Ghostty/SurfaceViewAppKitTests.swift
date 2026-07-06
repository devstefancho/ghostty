import Foundation
@testable import Ghostty
import Testing

struct SurfaceViewAppKitTests {
    @Test(arguments: [
        ("\u{0008}", true),
        ("\u{001F}", true),
        ("\u{007F}", false),
        (" ", false),
        ("h", false),
        ("", false),
        ("\u{0009}x", false),
        ("\u{0009}\u{0009}", false),
    ])
    func suppressesOnlySingleC0ControlTextWhileComposing(
        text: String,
        expected: Bool
    ) {
        #expect(
            Ghostty.SurfaceView.shouldSuppressComposingControlInput(
                text,
                composing: true
            ) == expected
        )
    }

    @Test func doesNotSuppressControlTextWhenNotComposing() {
        #expect(
            Ghostty.SurfaceView.shouldSuppressComposingControlInput(
                "\u{0008}",
                composing: false
            ) == false
        )
    }

    @Test func doesNotSuppressMissingText() {
        #expect(
            Ghostty.SurfaceView.shouldSuppressComposingControlInput(
                nil,
                composing: true
            ) == false
        )
    }

    @Test(arguments: [
        ("insertNewline:", true),
        ("insertTab:", true),
        ("cancelOperation:", true),
        ("deleteBackward:", true),
        ("noop:", true),
        ("moveLeft:", false),
        ("moveRight:", false),
        ("moveUp:", false),
        ("moveDown:", false),
        ("moveToBeginningOfLine:", false),
    ])
    func replaysOnlyNonMovementCommittedPreeditCommands(
        selectorName: String,
        expected: Bool
    ) {
        #expect(
            Ghostty.SurfaceView.shouldReplayCommittedPreeditCommand(
                NSSelectorFromString(selectorName)
            ) == expected
        )
    }

    @Test func doesNotReplayWithoutCommittedPreeditCommand() {
        #expect(
            Ghostty.SurfaceView.shouldReplayCommittedPreeditCommand(nil) == false
        )
    }
}

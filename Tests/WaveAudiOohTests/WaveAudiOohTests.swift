import XCTest
@testable import WaveAudiOoh

final class WaveAudiOohTests: XCTestCase {
    func testProjectDefaults() {
        let project = WaveProject(title: "Test")
        XCTAssertEqual(project.sampleRate, 48_000)
        XCTAssertEqual(project.bitDepth, 24)
        XCTAssertTrue(project.clips.isEmpty)
    }

    func testFormatExtensions() {
        XCTAssertEqual(WaveAudioFormat.m4a.fileExtension, "m4a")
        XCTAssertEqual(WaveAudioFormat.wav.fileExtension, "wav")
    }
}

import Foundation

struct FFmpegRun {
    let logLines: AsyncStream<String>
    let cancel: @Sendable () -> Void
}

protocol FFmpegRunner {
    func start(
        inputURL: URL,
        outputFolderURL: URL,
        preset: CompressionPreset
    ) -> FFmpegRun
}

/// Temporary implementation to validate UI flow (logs + cancellation) without executing ffmpeg yet.
final class MockFFmpegRunner: FFmpegRunner {
    func start(inputURL: URL, outputFolderURL: URL, preset: CompressionPreset) -> FFmpegRun {
        var task: Task<Void, Never>?

        let stream = AsyncStream<String> { continuation in
            task = Task {
                func sleep(_ ms: Int) async {
                    try? await Task.sleep(for: .milliseconds(ms))
                }

                continuation.yield("Validating input…")
                await sleep(250)
                guard !Task.isCancelled else { continuation.finish(); return }

                continuation.yield("Preset: \(preset.displayName)")
                await sleep(200)
                guard !Task.isCancelled else { continuation.finish(); return }

                continuation.yield("Building command…")
                await sleep(250)
                guard !Task.isCancelled else { continuation.finish(); return }

                continuation.yield("Running…")
                for i in 1...20 {
                    guard !Task.isCancelled else { continuation.finish(); return }
                    continuation.yield("progress: \(i * 5)%")
                    await sleep(180)
                }

                continuation.yield("Done.")
                continuation.finish()
            }

            continuation.onTermination = { @Sendable _ in
                task?.cancel()
            }
        }

        return FFmpegRun(
            logLines: stream,
            cancel: { task?.cancel() }
        )
    }
}



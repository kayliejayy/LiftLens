import Foundation

struct VisionBenchmarkSummary: Equatable {
    let frameCount: Int
    let inferenceCount: Int
    let averageLatencyMS: Double
    let p50LatencyMS: Double
    let p95LatencyMS: Double
    let averageFPS: Double

    static let empty = VisionBenchmarkSummary(
        frameCount: 0,
        inferenceCount: 0,
        averageLatencyMS: 0,
        p50LatencyMS: 0,
        p95LatencyMS: 0,
        averageFPS: 0
    )
}

final class VisionBenchmarkRecorder {
    private var latencies: [Double] = []
    private var firstFrameDate: Date?
    private var lastFrameDate: Date?
    private var frameCount = 0

    func recordFrame(at date: Date) {
        if firstFrameDate == nil {
            firstFrameDate = date
        }

        lastFrameDate = date
        frameCount += 1
    }

    func recordInferenceLatency(milliseconds: Double) {
        latencies.append(milliseconds)
    }

    func summary() -> VisionBenchmarkSummary {
        let sorted = latencies.sorted()
        let duration = max(lastFrameDate?.timeIntervalSince(firstFrameDate ?? Date()) ?? 0, 0.001)

        guard !sorted.isEmpty else {
            return VisionBenchmarkSummary(
                frameCount: frameCount,
                inferenceCount: 0,
                averageLatencyMS: 0,
                p50LatencyMS: 0,
                p95LatencyMS: 0,
                averageFPS: Double(frameCount) / duration
            )
        }

        return VisionBenchmarkSummary(
            frameCount: frameCount,
            inferenceCount: sorted.count,
            averageLatencyMS: sorted.reduce(0, +) / Double(sorted.count),
            p50LatencyMS: percentile(sorted, 0.50),
            p95LatencyMS: percentile(sorted, 0.95),
            averageFPS: Double(frameCount) / duration
        )
    }

    func reset() {
        latencies = []
        firstFrameDate = nil
        lastFrameDate = nil
        frameCount = 0
    }

    private func percentile(_ sortedValues: [Double], _ percentile: Double) -> Double {
        guard !sortedValues.isEmpty else { return 0 }
        let index = min(sortedValues.count - 1, Int(Double(sortedValues.count - 1) * percentile))
        return sortedValues[index]
    }
}

import CoreVideo
import Foundation
import YOLO26MLXSwift

final class YOLO26LiftLensVisionEngine {
    static let defaultInputSize = 416

    private let detector: YOLO26Detector
    private let tracker = YOLO26Tracker()
    private let primarySubjectTracker: YOLO26PrimarySubjectTracker
    private let benchmarkRecorder = VisionBenchmarkRecorder()

    init(
        modelURL: URL,
        inputSize: Int = YOLO26LiftLensVisionEngine.defaultInputSize,
        minimumConfidence: Float = 0.15
    ) throws {
        detector = try YOLO26Detector(
            modelURL: modelURL,
            config: .yolo26n(inputSize: inputSize, confidenceThreshold: minimumConfidence),
            labels: COCOClassLabels.names
        )

        primarySubjectTracker = YOLO26PrimarySubjectTracker(
            configuration: YOLO26PrimarySubjectTrackerConfiguration(
                targetClassID: 0,
                minimumConfidence: minimumConfidence,
                minimumHits: 1,
                tightRegionInsetRatio: 0.08
            )
        )
    }

    func process(pixelBuffer: CVPixelBuffer, timestamp: Date = Date()) async throws -> VisionFrameProcessingResult {
        benchmarkRecorder.recordFrame(at: timestamp)

        let result = try await detector.detect(.pixelBuffer(pixelBuffer))
        benchmarkRecorder.recordInferenceLatency(milliseconds: result.timings.totalMS)

        let tracking = tracker.update(with: result.detections)
        let primary = primarySubjectTracker.update(with: tracking)
        let observation = makeObservation(from: primary, timestamp: timestamp)

        return VisionFrameProcessingResult(
            observation: observation,
            benchmark: benchmarkRecorder.summary()
        )
    }

    func resetTracking() {
        tracker.reset()
        primarySubjectTracker.reset()
        benchmarkRecorder.reset()
    }

    private func makeObservation(
        from primary: YOLO26PrimarySubjectObservation,
        timestamp: Date
    ) -> PersonObservation? {
        guard primary.isLocked, let track = primary.track else {
            return nil
        }
        guard track.state == .active, track.detection.confidence >= 0.35 else {
            return nil
        }

        return PersonObservation(
            id: UUID(),
            timestamp: timestamp,
            boundingBox: primary.tightBoundingBox ?? track.detection.boundingBox,
            normalizedBoundingBox: primary.normalizedTightBoundingBox ?? track.detection.normalizedBoundingBox,
            confidence: Double(track.detection.confidence),
            source: .yolo26(trackID: primary.trackID),
            qualitySignal: CameraQualitySignal(
                state: .locked,
                message: "Primary user locked"
            )
        )
    }
}

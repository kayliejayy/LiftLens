import CoreGraphics
import Foundation

struct PersonObservation: Identifiable, Equatable {
    let id: UUID
    let timestamp: Date
    let boundingBox: CGRect
    let normalizedBoundingBox: CGRect
    let confidence: Double
    let source: VisionObservationSource
    let qualitySignal: CameraQualitySignal
}

enum VisionObservationSource: Equatable {
    case mock
    case yolo26(trackID: Int?)
}

struct CameraQualitySignal: Equatable {
    let state: CameraQualityState
    let message: String
}

enum CameraQualityState: String, Equatable {
    case searching
    case locked
    case lost
}

protocol VisionEngineProtocol {
    func start() async throws
    func stop() async
    var observations: AsyncStream<PersonObservation> { get }
}

struct VisionFrameProcessingResult: Equatable {
    let observation: PersonObservation?
    let benchmark: VisionBenchmarkSummary
}

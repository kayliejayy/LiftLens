import CoreGraphics
import CoreVideo
import ImageIO
import Vision

struct BodyPoseFrame: Equatable {
    let timestamp: Date
    let joints: [BodyJointName: BodyJoint]

    func joint(_ name: BodyJointName, minimumConfidence: Float = 0.35) -> BodyJoint? {
        guard let joint = joints[name], joint.confidence >= minimumConfidence else {
            return nil
        }

        return joint
    }
}

enum BodyJointName: String, Hashable {
    case neck
    case leftShoulder
    case rightShoulder
    case leftHip
    case rightHip
    case leftKnee
    case rightKnee
    case leftAnkle
    case rightAnkle
}

struct BodyJoint: Equatable {
    let location: CGPoint
    let confidence: Float
}

protocol BodyPoseEstimating {
    func estimatePose(
        in pixelBuffer: CVPixelBuffer,
        orientation: CGImagePropertyOrientation,
        regionOfInterest: CGRect?,
        timestamp: Date
    ) async throws -> BodyPoseFrame?
}

final class AppleVisionBodyPoseEstimator: BodyPoseEstimating {
    private let minimumConfidence: Float

    init(minimumConfidence: Float = 0.35) {
        self.minimumConfidence = minimumConfidence
    }

    func estimatePose(
        in pixelBuffer: CVPixelBuffer,
        orientation: CGImagePropertyOrientation = .right,
        regionOfInterest: CGRect? = nil,
        timestamp: Date = Date()
    ) async throws -> BodyPoseFrame? {
        try await Task.detached(priority: .userInitiated) { [minimumConfidence] in
            let request = VNDetectHumanBodyPoseRequest()
            if let regionOfInterest {
                request.regionOfInterest = regionOfInterest
            }
            let handler = VNImageRequestHandler(
                cvPixelBuffer: pixelBuffer,
                orientation: orientation,
                options: [:]
            )

            try handler.perform([request])

            guard let observation = request.results?.max(by: { lhs, rhs in
                lhs.confidence < rhs.confidence
            }) else {
                return nil
            }

            let recognizedPoints = try observation.recognizedPoints(.all)
            var joints: [BodyJointName: BodyJoint] = [:]

            for (visionName, appName) in Self.jointMap {
                guard let point = recognizedPoints[visionName], point.confidence >= minimumConfidence else {
                    continue
                }

                joints[appName] = BodyJoint(
                    location: point.location,
                    confidence: point.confidence
                )
            }

            return BodyPoseFrame(timestamp: timestamp, joints: joints)
        }.value
    }

    private static let jointMap: [VNHumanBodyPoseObservation.JointName: BodyJointName] = [
        .neck: .neck,
        .leftShoulder: .leftShoulder,
        .rightShoulder: .rightShoulder,
        .leftHip: .leftHip,
        .rightHip: .rightHip,
        .leftKnee: .leftKnee,
        .rightKnee: .rightKnee,
        .leftAnkle: .leftAnkle,
        .rightAnkle: .rightAnkle
    ]
}

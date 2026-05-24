import CoreGraphics
import Foundation

struct SquatTrackingState: Equatable {
    let repCount: Int
    let phase: SquatPhase
    let cue: SquatCue
    let kneeAngleDegrees: Double?
    let depthSignal: SquatDepthSignal
}

enum SquatPhase: String, Equatable {
    case searching = "Searching"
    case standing = "Standing"
    case lowering = "Lowering"
    case bottom = "Bottom"
    case rising = "Rising"
}

enum SquatDepthSignal: String, Equatable {
    case unknown = "Setup"
    case high = "High"
    case good = "Good"
}

struct SquatCue: Equatable {
    let title: String
    let detail: String

    static let setup = SquatCue(
        title: "Find your full-body frame",
        detail: "Stand where your shoulders, hips, knees, and ankles are visible."
    )

    static let standTall = SquatCue(
        title: "Stand tall",
        detail: "Reset at the top before starting the next rep."
    )

    static let lowerWithControl = SquatCue(
        title: "Lower with control",
        detail: "Keep the movement steady and stay centered in frame."
    )

    static let driveUp = SquatCue(
        title: "Drive up",
        detail: "Stand smoothly to finish the rep."
    )

    static let goodRep = SquatCue(
        title: "Rep counted",
        detail: "Good controlled squat."
    )

    static let keepGoing = SquatCue(
        title: "Keep moving",
        detail: "Stay steady through the full range."
    )
}

final class SquatMovementAnalyzer {
    var state = SquatTrackingState(
        repCount: 0,
        phase: .searching,
        cue: .setup,
        kneeAngleDegrees: nil,
        depthSignal: .unknown
    )

    private let standingKneeAngle: Double
    private let bottomKneeAngle: Double
    private var sawBottom = false
    private var isReadyToCount = false
    private var previousHipY: CGFloat?

    init(standingKneeAngle: Double = 155, bottomKneeAngle: Double = 118) {
        self.standingKneeAngle = standingKneeAngle
        self.bottomKneeAngle = bottomKneeAngle
    }

    @discardableResult
    func update(with pose: BodyPoseFrame?) -> SquatTrackingState {
        guard let pose, let geometry = SquatGeometry(pose: pose) else {
            state = SquatTrackingState(
                repCount: state.repCount,
                phase: .searching,
                cue: .setup,
                kneeAngleDegrees: nil,
                depthSignal: .unknown
            )
            return state
        }

        let hipDelta = previousHipY.map { geometry.hipMidpoint.y - $0 } ?? 0
        previousHipY = geometry.hipMidpoint.y

        let nextPhase = phase(for: geometry.kneeAngleDegrees, hipDelta: hipDelta)
        let countedRep = shouldCountRep(nextPhase: nextPhase)

        if nextPhase == .standing {
            isReadyToCount = true
        }

        if nextPhase == .bottom {
            sawBottom = true
        }

        if countedRep {
            sawBottom = false
        }

        state = SquatTrackingState(
            repCount: state.repCount + (countedRep ? 1 : 0),
            phase: nextPhase,
            cue: cue(for: nextPhase, countedRep: countedRep),
            kneeAngleDegrees: geometry.kneeAngleDegrees,
            depthSignal: geometry.kneeAngleDegrees <= bottomKneeAngle ? .good : .high
        )

        return state
    }

    func prime(with pose: BodyPoseFrame?) {
        guard let pose, let geometry = SquatGeometry(pose: pose) else {
            return
        }

        previousHipY = geometry.hipMidpoint.y

        if geometry.kneeAngleDegrees >= standingKneeAngle {
            isReadyToCount = true
            state = SquatTrackingState(
                repCount: state.repCount,
                phase: .standing,
                cue: .standTall,
                kneeAngleDegrees: geometry.kneeAngleDegrees,
                depthSignal: .high
            )
        }
    }

    func reset() {
        sawBottom = false
        isReadyToCount = false
        previousHipY = nil
        state = SquatTrackingState(
            repCount: 0,
            phase: .searching,
            cue: .setup,
            kneeAngleDegrees: nil,
            depthSignal: .unknown
        )
    }

    private func phase(for kneeAngle: Double, hipDelta: CGFloat) -> SquatPhase {
        if kneeAngle >= standingKneeAngle {
            return .standing
        }

        if kneeAngle <= bottomKneeAngle {
            return .bottom
        }

        if hipDelta < -0.01 {
            return .lowering
        }

        if hipDelta > 0.01 {
            return .rising
        }

        return state.phase == .bottom ? .rising : .lowering
    }

    private func shouldCountRep(nextPhase: SquatPhase) -> Bool {
        isReadyToCount && sawBottom && nextPhase == .standing
    }

    private func cue(for phase: SquatPhase, countedRep: Bool) -> SquatCue {
        if countedRep {
            return .goodRep
        }

        switch phase {
        case .searching:
            return .setup
        case .standing:
            return .standTall
        case .lowering:
            return .lowerWithControl
        case .bottom:
            return .driveUp
        case .rising:
            return .driveUp
        }
    }
}

private struct SquatGeometry {
    let hipMidpoint: CGPoint
    let kneeAngleDegrees: Double

    init?(pose: BodyPoseFrame) {
        guard
            let hip = Self.average(
                pose.joint(.leftHip),
                pose.joint(.rightHip)
            ),
            let knee = Self.average(
                pose.joint(.leftKnee),
                pose.joint(.rightKnee)
            ),
            let ankle = Self.average(
                pose.joint(.leftAnkle),
                pose.joint(.rightAnkle)
            )
        else {
            return nil
        }

        hipMidpoint = hip.location
        kneeAngleDegrees = Self.angleDegrees(a: hip.location, b: knee.location, c: ankle.location)
    }

    private static func average(_ first: BodyJoint?, _ second: BodyJoint?) -> BodyJoint? {
        switch (first, second) {
        case let (first?, second?):
            return BodyJoint(
                location: CGPoint(
                    x: (first.location.x + second.location.x) / 2,
                    y: (first.location.y + second.location.y) / 2
                ),
                confidence: min(first.confidence, second.confidence)
            )
        case let (joint?, nil), let (nil, joint?):
            return joint
        case (nil, nil):
            return nil
        }
    }

    private static func angleDegrees(a: CGPoint, b: CGPoint, c: CGPoint) -> Double {
        let vectorA = CGVector(dx: a.x - b.x, dy: a.y - b.y)
        let vectorC = CGVector(dx: c.x - b.x, dy: c.y - b.y)
        let dot = vectorA.dx * vectorC.dx + vectorA.dy * vectorC.dy
        let magnitudeA = sqrt(vectorA.dx * vectorA.dx + vectorA.dy * vectorA.dy)
        let magnitudeC = sqrt(vectorC.dx * vectorC.dx + vectorC.dy * vectorC.dy)

        guard magnitudeA > 0, magnitudeC > 0 else {
            return 180
        }

        let cosine = max(-1, min(1, dot / (magnitudeA * magnitudeC)))
        return acos(cosine) * 180 / .pi
    }
}

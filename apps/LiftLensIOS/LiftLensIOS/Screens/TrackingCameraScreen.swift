import AVFoundation
import SwiftUI
import UIKit

struct TrackingCameraScreen: View {
    let exercise: Exercise
    let onFinish: (Int, TimeInterval) -> Void

    @StateObject private var cameraTracker = CameraSquatTrackingViewModel()
    @State private var repCount = 0
    @State private var elapsedSeconds = 0
    @State private var isTracking = true

    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        VStack(spacing: 0) {
            CameraPreview(session: cameraTracker.session)
                .overlay(alignment: .topLeading) {
                    CameraStatusPill(text: cameraTracker.cameraStatus)
                        .padding(.top, 58)
                        .padding(.leading, 16)
                }
                .overlay(alignment: .topTrailing) {
                    Button(action: cameraTracker.switchCamera) {
                        Image(systemName: "camera.rotate")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundStyle(.white)
                            .frame(width: 44, height: 44)
                            .background(.black.opacity(0.45))
                            .clipShape(Circle())
                    }
                    .accessibilityLabel("Switch camera")
                    .padding(.top, 50)
                    .padding(.trailing, 16)
                }
                .overlay {
                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                        .stroke(.white.opacity(0.55), lineWidth: 2)
                        .frame(width: 220, height: 330)
                }
                .frame(maxWidth: .infinity)
                .frame(height: 430)
                .background(Color.black)

            VStack(alignment: .leading, spacing: 18) {
                HStack(alignment: .firstTextBaseline) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(exercise.name)
                            .font(.title2.weight(.bold))
                            .foregroundStyle(LiftLensTheme.ink)

                        Text(isTracking ? cameraTracker.trackingStatus : "Set ready to save")
                            .font(.subheadline)
                            .foregroundStyle(LiftLensTheme.muted)
                    }

                    Spacer()

                    Text(formattedTime)
                        .font(.system(.title3, design: .monospaced).weight(.semibold))
                        .foregroundStyle(LiftLensTheme.ink)
                }

                HStack(spacing: 12) {
                    StatTile(title: "Reps", value: "\(repCount)")
                    StatTile(title: "Target", value: "5-8")
                    StatTile(title: "YOLO", value: cameraTracker.yoloSignalTitle)
                }

                InfoRow(
                    symbol: "figure.squat",
                    title: guidanceTitle,
                    subtitle: guidanceSubtitle
                )

                HStack(spacing: 12) {
                    Button(action: subtractRep) {
                        Label("Rep", systemImage: "minus")
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                    }
                    .buttonStyle(.plain)
                    .foregroundStyle(LiftLensTheme.accent)
                    .background(LiftLensTheme.surface)
                    .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                            .stroke(LiftLensTheme.line)
                    )

                    Button(action: addRep) {
                        Label("Rep", systemImage: "plus")
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                    }
                    .buttonStyle(.plain)
                    .foregroundStyle(LiftLensTheme.accent)
                    .background(LiftLensTheme.surface)
                    .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                            .stroke(LiftLensTheme.line)
                    )

                    Button(action: endSet) {
                        Label("End set", systemImage: "stop.fill")
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                    }
                    .buttonStyle(.plain)
                    .foregroundStyle(.white)
                    .background(LiftLensTheme.secondaryAccent)
                    .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                }
            }
            .padding(20)
            .background(LiftLensTheme.background)
        }
        .ignoresSafeArea(edges: .top)
        .navigationTitle("Tracking")
        .navigationBarTitleDisplayMode(.inline)
        .onReceive(timer) { _ in
            tickTimer()
        }
        .onReceive(cameraTracker.$trackingState) { state in
            repCount = state.repCount
        }
        .task {
            await cameraTracker.start()
        }
        .onDisappear {
            cameraTracker.stop()
        }
    }

    private var formattedTime: String {
        let minutes = elapsedSeconds / 60
        let seconds = elapsedSeconds % 60
        return String(format: "%01d:%02d", minutes, seconds)
    }

    private var guidanceTitle: String {
        if cameraTracker.setupState != .tracking {
            return cameraTracker.setupState.title
        }

        if repCount == 0 {
            return "Turn sideways before starting"
        }

        return "Keep the same side angle"
    }

    private var guidanceSubtitle: String {
        if cameraTracker.setupState != .tracking {
            return cameraTracker.setupState.subtitle
        }

        if repCount == 0 {
            return "Squat tracking works best from the side. Keep shoulders, hips, knees, and ankles visible."
        }

        return "Changing to a front angle mid-set can add false reps. Use the rep controls if the counter needs a quick fix."
    }

    private func tickTimer() {
        guard isTracking else { return }
        elapsedSeconds += 1
    }

    private func addRep() {
        guard isTracking else { return }
        cameraTracker.addManualRep()
    }

    private func subtractRep() {
        guard isTracking else { return }
        cameraTracker.subtractManualRep()
    }

    private func endSet() {
        isTracking = false
        cameraTracker.stop()
        onFinish(repCount, TimeInterval(max(elapsedSeconds, 1)))
    }
}

@MainActor
private final class CameraSquatTrackingViewModel: NSObject, ObservableObject {
    let session = AVCaptureSession()

    @Published var trackingState = SquatTrackingState(
        repCount: 0,
        phase: .searching,
        cue: .setup,
        kneeAngleDegrees: nil,
        depthSignal: .unknown
    )
    @Published var cameraStatus = "Camera starting"
    @Published var cameraPosition: AVCaptureDevice.Position = .back
    @Published var yoloSignal = CameraQualitySignal(
        state: .searching,
        message: "YOLO starting"
    )
    @Published var setupState: TrackingSetupState = .findingSubject

    var trackingStatus: String {
        if yoloSignal.state != .locked {
            return "\(yoloSignal.message) (\(cameraPositionLabel))"
        }

        if setupState != .tracking {
            return setupState.title
        }

        switch trackingState.phase {
        case .searching:
            return "YOLO locked - looking for skeleton (\(cameraPositionLabel))"
        default:
            return "YOLO locked - squat tracking active (\(cameraPositionLabel))"
        }
    }

    var yoloSignalTitle: String {
        switch yoloSignal.state {
        case .searching:
            "Search"
        case .locked:
            "Locked"
        case .lost:
            "Lost"
        }
    }

    private var cameraPositionLabel: String {
        cameraPosition == .front ? "front camera" : "back camera"
    }

    private let pipeline = SquatPosePipeline()
    private let sessionQueue = DispatchQueue(label: "com.liftlens.camera.session")
    private let videoQueue = DispatchQueue(label: "com.liftlens.camera.video")
    private var activeInput: AVCaptureDeviceInput?
    private var videoOutput: AVCaptureVideoDataOutput?
    private var isConfigured = false
    private var isProcessingFrame = false
    private var lastPoseRequest = Date.distantPast

    func start() async {
        let authorized = await requestCameraAccess()

        guard authorized else {
            cameraStatus = "Camera access needed"
            return
        }

        cameraStatus = "Camera active"
        configureIfNeeded()

        let session = session
        sessionQueue.async { [weak self] in
            guard self != nil else { return }
            if !session.isRunning {
                session.startRunning()
            }
        }
    }

    func stop() {
        let session = session
        sessionQueue.async {
            guard session.isRunning else { return }
            session.stopRunning()
        }
    }

    func switchCamera() {
        let nextPosition: AVCaptureDevice.Position = cameraPosition == .front ? .back : .front
        cameraPosition = nextPosition
        cameraStatus = "\(nextPosition == .front ? "Front" : "Back") camera active"

        reconfigureCamera(position: nextPosition)

        Task {
            await pipeline.reset()
            await MainActor.run {
                yoloSignal = CameraQualitySignal(
                    state: .searching,
                    message: "YOLO searching"
                )
                setupState = .findingSubject
            }
        }
    }

    func addManualRep() {
        setManualRepCount(trackingState.repCount + 1)
    }

    func subtractManualRep() {
        setManualRepCount(max(0, trackingState.repCount - 1))
    }

    private func setManualRepCount(_ count: Int) {
        trackingState = SquatTrackingState(
            repCount: count,
            phase: trackingState.phase,
            cue: trackingState.cue,
            kneeAngleDegrees: trackingState.kneeAngleDegrees,
            depthSignal: trackingState.depthSignal
        )
        Task {
            await pipeline.setManualRepCount(count)
        }
    }

    private func requestCameraAccess() async -> Bool {
        switch AVCaptureDevice.authorizationStatus(for: .video) {
        case .authorized:
            return true
        case .notDetermined:
            return await AVCaptureDevice.requestAccess(for: .video)
        case .denied, .restricted:
            return false
        @unknown default:
            return false
        }
    }

    private func configureIfNeeded() {
        guard !isConfigured else { return }
        isConfigured = true

        session.beginConfiguration()
        session.sessionPreset = .high

        defer {
            session.commitConfiguration()
        }

        guard installCameraInput(position: cameraPosition) else {
            return
        }

        let output = AVCaptureVideoDataOutput()
        output.videoSettings = [
            kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA
        ]
        output.alwaysDiscardsLateVideoFrames = true
        output.setSampleBufferDelegate(self, queue: videoQueue)

        guard session.canAddOutput(output) else {
            cameraStatus = "Camera output unavailable"
            return
        }

        session.addOutput(output)
        videoOutput = output
        applyVideoConnectionSettings()
    }

    private func reconfigureCamera(position: AVCaptureDevice.Position) {
        session.beginConfiguration()

        _ = installCameraInput(position: position)
        applyVideoConnectionSettings()

        session.commitConfiguration()
    }

    private func installCameraInput(position: AVCaptureDevice.Position) -> Bool {
        if let activeInput {
            session.removeInput(activeInput)
            self.activeInput = nil
        }

        guard
            let camera = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: position),
            let input = try? AVCaptureDeviceInput(device: camera),
            session.canAddInput(input)
        else {
            cameraStatus = "\(position == .front ? "Front" : "Back") camera unavailable"
            return false
        }

        session.addInput(input)
        activeInput = input
        return true
    }

    private func applyVideoConnectionSettings() {
        guard let connection = videoOutput?.connection(with: .video) else {
            return
        }

        if connection.isVideoMirroringSupported {
            connection.isVideoMirrored = cameraPosition == .front
        }

        if connection.isVideoRotationAngleSupported(90) {
            connection.videoRotationAngle = 90
        }
    }
}

extension CameraSquatTrackingViewModel: AVCaptureVideoDataOutputSampleBufferDelegate {
    nonisolated func captureOutput(
        _ output: AVCaptureOutput,
        didOutput sampleBuffer: CMSampleBuffer,
        from connection: AVCaptureConnection
    ) {
        guard let pixelBuffer = CMSampleBufferGetImageBuffer(sampleBuffer) else {
            return
        }

        let now = Date()

        Task { @MainActor [weak self] in
            guard let self else { return }
            guard !isProcessingFrame, now.timeIntervalSince(lastPoseRequest) > 0.18 else {
                return
            }

            isProcessingFrame = true
            lastPoseRequest = now

            Task {
                let orientation = self.cameraPosition == .front
                    ? CGImagePropertyOrientation.leftMirrored
                    : CGImagePropertyOrientation.right
                let output = await self.pipeline.process(
                    pixelBuffer: pixelBuffer,
                    orientation: orientation,
                    timestamp: now
                )
                await MainActor.run {
                    self.trackingState = output.trackingState
                    self.yoloSignal = output.yoloSignal
                    self.setupState = output.setupState
                    self.isProcessingFrame = false
                }
            }
        }
    }
}

private struct SquatPosePipelineOutput: Equatable {
    let trackingState: SquatTrackingState
    let yoloSignal: CameraQualitySignal
    let setupState: TrackingSetupState
}

private enum TrackingSetupState: Equatable {
    case findingSubject
    case findingSkeleton
    case readyToStart
    case tracking

    var title: String {
        switch self {
        case .findingSubject:
            "Finding you"
        case .findingSkeleton:
            "Find your full-body frame"
        case .readyToStart:
            "Ready to start"
        case .tracking:
            "Tracking"
        }
    }

    var subtitle: String {
        switch self {
        case .findingSubject:
            "Step into frame so YOLO26 can lock onto you."
        case .findingSkeleton:
            "Keep shoulders, hips, knees, and ankles visible."
        case .readyToStart:
            "Begin with a steady side-view squat when you are ready."
        case .tracking:
            "Keep the same side angle for the full set."
        }
    }
}

private actor SquatPosePipeline {
    private let estimator = AppleVisionBodyPoseEstimator()
    private let analyzer = SquatMovementAnalyzer()
    private var yoloEngine: YOLO26LiftLensVisionEngine?
    private var yoloLoadAttempted = false
    private var setupState: TrackingSetupState = .findingSubject
    private var readyFrameCount = 0
    private var readySince: Date?
    private var lastYoloLock: Date?
    private var hasAcquiredSubject = false
    private var hasEnteredWorkout = false
    private var previousSetupHipY: CGFloat?
    private var modelUnavailableSignal = CameraQualitySignal(
        state: .lost,
        message: "YOLO model missing"
    )

    func process(
        pixelBuffer: CVPixelBuffer,
        orientation: CGImagePropertyOrientation,
        timestamp: Date
    ) async -> SquatPosePipelineOutput {
        let yoloResult = await processYOLO(pixelBuffer: pixelBuffer, timestamp: timestamp)

        if yoloResult.signal.state == .locked {
            lastYoloLock = timestamp
            hasAcquiredSubject = true
        }

        let hasRecentSubjectLock = lastYoloLock
            .map { timestamp.timeIntervalSince($0) < 1.4 } ?? false
        let hasSubjectLock = hasAcquiredSubject || hasRecentSubjectLock
        let displayYoloSignal = hasSubjectLock
            ? CameraQualitySignal(state: .locked, message: "Primary user locked")
            : yoloResult.signal

        guard hasSubjectLock else {
            setupState = .findingSubject
            readyFrameCount = 0
            readySince = nil
            previousSetupHipY = nil
            return SquatPosePipelineOutput(
                trackingState: analyzer.update(with: nil),
                yoloSignal: displayYoloSignal,
                setupState: setupState
            )
        }

        do {
            let pose = try await estimator.estimatePose(
                in: pixelBuffer,
                orientation: orientation,
                regionOfInterest: nil,
                timestamp: timestamp
            )
            let nextSetupState = updateSetupState(with: pose, timestamp: timestamp)
            let nextTrackingState: SquatTrackingState
            switch nextSetupState {
            case .tracking:
                nextTrackingState = analyzer.update(with: pose)
            case .findingSubject, .findingSkeleton:
                nextTrackingState = analyzer.update(with: nil)
            case .readyToStart:
                nextTrackingState = analyzer.state
            }

            return SquatPosePipelineOutput(
                trackingState: nextTrackingState,
                yoloSignal: displayYoloSignal,
                setupState: nextSetupState
            )
        } catch {
            setupState = hasEnteredWorkout ? .tracking : .findingSkeleton
            return SquatPosePipelineOutput(
                trackingState: analyzer.update(with: nil),
                yoloSignal: displayYoloSignal,
                setupState: setupState
            )
        }
    }

    func setManualRepCount(_ count: Int) {
        analyzer.setRepCount(count)
    }

    func reset() {
        analyzer.reset()
        yoloEngine?.resetTracking()
        setupState = .findingSubject
        readyFrameCount = 0
        readySince = nil
        lastYoloLock = nil
        hasAcquiredSubject = false
        hasEnteredWorkout = false
        previousSetupHipY = nil
    }

    private func updateSetupState(with pose: BodyPoseFrame?, timestamp: Date) -> TrackingSetupState {
        guard let pose, hasFullBodySkeleton(pose) else {
            setupState = hasEnteredWorkout ? .tracking : .findingSkeleton
            readyFrameCount = 0
            readySince = nil
            previousSetupHipY = nil
            return setupState
        }

        hasEnteredWorkout = true
        setupState = .tracking
        return setupState
    }

    private func hasFullBodySkeleton(_ pose: BodyPoseFrame) -> Bool {
        let hasHip = pose.joint(.leftHip) != nil || pose.joint(.rightHip) != nil
        let hasKnee = pose.joint(.leftKnee) != nil || pose.joint(.rightKnee) != nil
        let hasAnkle = pose.joint(.leftAnkle) != nil || pose.joint(.rightAnkle) != nil
        return hasHip && hasKnee && hasAnkle
    }

    private func isStandingStartPose(_ pose: BodyPoseFrame) -> Bool {
        guard
            let hip = averagedJoint(pose.joint(.leftHip), pose.joint(.rightHip)),
            let knee = averagedJoint(pose.joint(.leftKnee), pose.joint(.rightKnee)),
            let ankle = averagedJoint(pose.joint(.leftAnkle), pose.joint(.rightAnkle))
        else {
            return false
        }

        return angleDegrees(a: hip.location, b: knee.location, c: ankle.location) >= 135
    }

    private func averagedJoint(_ first: BodyJoint?, _ second: BodyJoint?) -> BodyJoint? {
        switch (first, second) {
        case let (first?, second?):
            BodyJoint(
                location: CGPoint(
                    x: (first.location.x + second.location.x) / 2,
                    y: (first.location.y + second.location.y) / 2
                ),
                confidence: min(first.confidence, second.confidence)
            )
        case let (joint?, nil), let (nil, joint?):
            joint
        case (nil, nil):
            nil
        }
    }

    private func angleDegrees(a: CGPoint, b: CGPoint, c: CGPoint) -> Double {
        let vectorA = CGVector(dx: a.x - b.x, dy: a.y - b.y)
        let vectorC = CGVector(dx: c.x - b.x, dy: c.y - b.y)
        let dot = vectorA.dx * vectorC.dx + vectorA.dy * vectorC.dy
        let magnitudeA = sqrt(vectorA.dx * vectorA.dx + vectorA.dy * vectorA.dy)
        let magnitudeC = sqrt(vectorC.dx * vectorC.dx + vectorC.dy * vectorC.dy)

        guard magnitudeA > 0, magnitudeC > 0 else {
            return 0
        }

        let cosine = max(-1, min(1, dot / (magnitudeA * magnitudeC)))
        return acos(cosine) * 180 / .pi
    }

    private func processYOLO(
        pixelBuffer: CVPixelBuffer,
        timestamp: Date
    ) async -> (signal: CameraQualitySignal, visionRegionOfInterest: CGRect?) {
        guard let engine = loadYOLOEngineIfNeeded() else {
            return (modelUnavailableSignal, nil)
        }

        do {
            let result = try await engine.process(pixelBuffer: pixelBuffer, timestamp: timestamp)
            guard let observation = result.observation else {
                return (
                    CameraQualitySignal(state: .searching, message: "YOLO searching"),
                    nil
                )
            }

            return (
                observation.qualitySignal,
                nil
            )
        } catch {
            return (
                CameraQualitySignal(state: .lost, message: "YOLO unavailable"),
                nil
            )
        }
    }

    private func loadYOLOEngineIfNeeded() -> YOLO26LiftLensVisionEngine? {
        if let yoloEngine {
            return yoloEngine
        }

        guard !yoloLoadAttempted else {
            return nil
        }

        yoloLoadAttempted = true

        guard let modelURL = Bundle.main.url(forResource: "yolo26n-mlx-swift", withExtension: nil) else {
            modelUnavailableSignal = CameraQualitySignal(
                state: .lost,
                message: "YOLO model missing"
            )
            return nil
        }

        do {
            let engine = try YOLO26LiftLensVisionEngine(modelURL: modelURL)
            yoloEngine = engine
            return engine
        } catch {
            modelUnavailableSignal = CameraQualitySignal(
                state: .lost,
                message: "YOLO bundle incomplete"
            )
            return nil
        }
    }
}

private struct CameraPreview: UIViewRepresentable {
    let session: AVCaptureSession

    func makeUIView(context: Context) -> CameraPreviewView {
        let view = CameraPreviewView()
        view.previewLayer.session = session
        view.previewLayer.videoGravity = .resizeAspectFill
        return view
    }

    func updateUIView(_ uiView: CameraPreviewView, context: Context) {
        uiView.previewLayer.session = session
    }
}

private final class CameraPreviewView: UIView {
    override class var layerClass: AnyClass {
        AVCaptureVideoPreviewLayer.self
    }

    var previewLayer: AVCaptureVideoPreviewLayer {
        layer as! AVCaptureVideoPreviewLayer
    }
}

private struct CameraStatusPill: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.caption.weight(.semibold))
            .foregroundStyle(.white)
            .padding(.horizontal, 10)
            .padding(.vertical, 7)
            .background(.black.opacity(0.45))
            .clipShape(Capsule())
    }
}

private extension SquatMovementAnalyzer {
    func setRepCount(_ count: Int) {
        state = SquatTrackingState(
            repCount: count,
            phase: state.phase,
            cue: state.cue,
            kneeAngleDegrees: state.kneeAngleDegrees,
            depthSignal: state.depthSignal
        )
    }
}

private extension Exercise {
    var symbolName: String {
        switch id {
        case Exercise.wallPushUp.id, Exercise.pushUp.id:
            "figure.strengthtraining.traditional"
        case Exercise.deadBug.id, Exercise.plank.id:
            "figure.core.training"
        case Exercise.bandRow.id, Exercise.dumbbellCurl.id:
            "dumbbell"
        default:
            "figure.squat"
        }
    }
}

private struct StatTile: View {
    let title: String
    let value: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption.weight(.semibold))
                .foregroundStyle(LiftLensTheme.muted)

            Text(value)
                .font(.title2.weight(.bold))
                .foregroundStyle(LiftLensTheme.ink)
                .lineLimit(1)
                .minimumScaleFactor(0.75)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(LiftLensTheme.surface)
        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .stroke(LiftLensTheme.line)
        )
    }
}

#Preview {
    NavigationStack {
        TrackingCameraScreen(exercise: .bodyweightSquat, onFinish: { _, _ in })
    }
}

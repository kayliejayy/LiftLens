# YOLO26 MLX Reference Notes

## Why It Fits LiftLens

LiftLens needs fast local computer vision. YOLO26 MLX provides an Apple Silicon-native path for detection/tracking/segmentation workflows.

## Relevant Capabilities from webAI Repo

- Pure MLX runtime.
- Apple Silicon optimized.
- Object detection.
- Multi-object tracking with ByteTrack / BoT-SORT.
- Instance segmentation.
- Training/fine-tuning pipeline.
- Webcam/video/frame processing support.

## Hackathon Use

Recommended first model:
- `yolo26n` for low-latency person tracking.
- `yolo26s` if accuracy helps and FPS remains acceptable.
- `yolo26n-seg` if silhouette segmentation improves rep logic.

## Important Constraint

The current webAI repo documentation highlights detection, tracking, and segmentation. Do not assume full pose/keypoint support from the repo unless verified.

## LiftLens Strategy

Use YOLO26 MLX for:
- detecting/tracking the person
- detecting broad visible equipment where possible
- tracking object/person movement over time
- creating a local on-device perception loop

Use separate future methods for:
- advanced pose estimation
- detailed biomechanical form scoring
- clinical-grade movement analysis

# Rep Counting and Form Strategy

## Reality Check

YOLO26 MLX is excellent for local object detection/tracking/segmentation in the current webAI repo. Full form checking usually requires pose/keypoints, exercise-specific calibration, or a second model. For the hackathon, keep form feedback narrow and conservative.

## Recommended v1: Rep Counting First

Start with one movement where bounding box or silhouette movement can count reps:

## Bodyweight Squat

Possible signals:
- vertical movement of person bounding box center
- change in person box height
- segmentation/silhouette lower/upper phase if available
- temporal smoothing over frames

State machine:

```text
standing/top
  → descending
  → bottom
  → ascending
  → standing/top
  = one rep
```

## Push-Up

Possible signals:
- side camera required
- body box vertical center changes
- shoulder/torso region movement is hard without pose
- count only if camera angle is controlled

## Dumbbell Curl

Attractive for demo but riskier.

Possible signals:
- custom dumbbell detector
- controlled colored dumbbell marker
- object position relative to torso/person bbox
- rep phase from dumbbell vertical path

## Form Cue Strategy

Use cues, not correctness claims.

Examples:
- “Range of motion may be shallow.”
- “Movement tempo looked rushed.”
- “Camera angle too front-facing for this cue.”
- “Rep counted with low confidence.”
- “Try keeping the movement more consistent.”

## Form Cue Levels

```text
none       -> no cue
info       -> camera/setup cue
review     -> low confidence or inconsistent rep
encourage  -> positive reinforcement
```

## Avoid

- “Perfect form.”
- “Safe form.”
- “You will not get injured.”
- “This replaces a trainer/doctor.”

## Future Direction

For stronger form analysis:
- add pose/keypoint estimation
- add exercise-specific calibration
- evaluate against human-labeled reps
- allow user to choose front/side camera angle
- store rep-level metrics for review

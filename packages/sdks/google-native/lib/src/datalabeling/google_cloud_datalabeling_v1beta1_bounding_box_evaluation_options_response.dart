// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Options regarding evaluation between bounding boxes.
class const GoogleCloudDatalabelingV1beta1BoundingBoxEvaluationOptionsResponse({
  /// Minimum [intersection-over-union (IOU)](/vision/automl/object-detection/docs/evaluate#intersection-over-union) required for 2 bounding boxes to be considered a match. This must be a number between 0 and 1.
  required final pulumi.Input<double> iouThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'iouThreshold': iouThreshold};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iouThreshold: pulumi.decodeInput(
        map['iouThreshold'],
        pulumi.decodeNumber,
      ),
    );
  }
}

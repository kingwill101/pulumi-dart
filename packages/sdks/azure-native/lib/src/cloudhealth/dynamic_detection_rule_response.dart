// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ML-based evaluation rule for a signal definition
class const DynamicDetectionRuleResponse({
  /// Threshold direction
  required final pulumi.Input<String> dynamicThresholdDirection,

  /// ML model to use for dynamic thresholds
  required final pulumi.Input<String> dynamicThresholdModel,

  /// ML model sensitivity. Lowest value = high sensitivity. Supported step size = 0.5
  required final pulumi.Input<double> modelSensitivity,

  /// Start time of the training in UTC.
  final pulumi.Input<String?>? trainingStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dynamicThresholdDirection': dynamicThresholdDirection,
      'dynamicThresholdModel': dynamicThresholdModel,
      'modelSensitivity': modelSensitivity,
      'trainingStartTime': ?trainingStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dynamicThresholdDirection: pulumi.decodeInput(
        map['dynamicThresholdDirection'],
        pulumi.decodeString,
      ),
      dynamicThresholdModel: pulumi.decodeInput(
        map['dynamicThresholdModel'],
        pulumi.decodeString,
      ),
      modelSensitivity: pulumi.decodeInput(
        map['modelSensitivity'],
        pulumi.decodeNumber,
      ),
      trainingStartTime: pulumi.decodeOptionalInput(
        map['trainingStartTime'],
        pulumi.decodeString,
      ),
    );
  }
}

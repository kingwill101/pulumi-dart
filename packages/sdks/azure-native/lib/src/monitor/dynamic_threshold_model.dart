import 'package:pulumi/pulumi.dart' as pulumi;

/// ML model to use for dynamic thresholds
enum DynamicThresholdModel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  anomalyDetection("AnomalyDetection");

  static DynamicThresholdModel fromValue(String value) => switch (value) {
    "AnomalyDetection" => .anomalyDetection,
    _ => throw ArgumentError('Unknown DynamicThresholdModel value: $value'),
  };
}

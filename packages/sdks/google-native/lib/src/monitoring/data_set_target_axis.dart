import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The target axis to use for plotting the metric.
enum DataSetTargetAxis(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  targetAxisUnspecified("TARGET_AXIS_UNSPECIFIED"),
  y1("Y1"),
  y2("Y2");

  static DataSetTargetAxis fromValue(String value) => switch (value) {
    "TARGET_AXIS_UNSPECIFIED" => .targetAxisUnspecified,
    "Y1" => .y1,
    "Y2" => .y2,
    _ => throw ArgumentError('Unknown DataSetTargetAxis value: $value'),
  };
}

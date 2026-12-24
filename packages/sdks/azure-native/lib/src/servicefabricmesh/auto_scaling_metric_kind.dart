import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of auto scaling metric
enum AutoScalingMetricKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueResource("Resource");

  static AutoScalingMetricKind fromValue(String value) => switch (value) {
    "Resource" => .valueResource,
    _ => throw ArgumentError('Unknown AutoScalingMetricKind value: $value'),
  };
}

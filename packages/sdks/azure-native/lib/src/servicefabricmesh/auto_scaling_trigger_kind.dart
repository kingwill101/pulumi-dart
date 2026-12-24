import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of auto scaling trigger
enum AutoScalingTriggerKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAverageLoad("AverageLoad");

  static AutoScalingTriggerKind fromValue(String value) => switch (value) {
    "AverageLoad" => .valueAverageLoad,
    _ => throw ArgumentError('Unknown AutoScalingTriggerKind value: $value'),
  };
}

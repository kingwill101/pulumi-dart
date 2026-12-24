import 'package:pulumi/pulumi.dart' as pulumi;

/// Supported type this scheduled task represents.
enum ScheduledType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStopDevBox("StopDevBox");

  static ScheduledType fromValue(String value) => switch (value) {
    "StopDevBox" => .valueStopDevBox,
    _ => throw ArgumentError('Unknown ScheduledType value: $value'),
  };
}

import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of job trigger
enum TriggerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueManual("Manual");

  static TriggerType fromValue(String value) => switch (value) {
    "Manual" => .valueManual,
    _ => throw ArgumentError('Unknown TriggerType value: $value'),
  };
}

import 'package:pulumi/pulumi.dart' as pulumi;

/// The qos type of the pool
enum QosType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAuto("Auto"),
  valueManual("Manual");

  static QosType fromValue(String value) => switch (value) {
    "Auto" => .valueAuto,
    "Manual" => .valueManual,
    _ => throw ArgumentError('Unknown QosType value: $value'),
  };
}

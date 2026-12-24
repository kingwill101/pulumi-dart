import 'package:pulumi/pulumi.dart' as pulumi;

/// Enable Log On Disk or not.
enum EnableStatusEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static EnableStatusEnum fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown EnableStatusEnum value: $value'),
  };
}

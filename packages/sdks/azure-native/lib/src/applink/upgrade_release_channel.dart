import 'package:pulumi/pulumi.dart' as pulumi;

/// Release channel
enum UpgradeReleaseChannel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  rapid("Rapid"),
  stable("Stable");

  static UpgradeReleaseChannel fromValue(String value) => switch (value) {
    "Rapid" => .rapid,
    "Stable" => .stable,
    _ => throw ArgumentError('Unknown UpgradeReleaseChannel value: $value'),
  };
}

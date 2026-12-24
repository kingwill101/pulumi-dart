import 'package:pulumi/pulumi.dart' as pulumi;

/// The upgrade channel of the agent
enum UpgradeChannel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  preview("Preview"),
  stable("Stable");

  static UpgradeChannel fromValue(String value) => switch (value) {
    "Preview" => .preview,
    "Stable" => .stable,
    _ => throw ArgumentError('Unknown UpgradeChannel value: $value'),
  };
}

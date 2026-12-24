import 'package:pulumi/pulumi.dart' as pulumi;

/// Upgrade mode.
enum UpgradeMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  fullyManaged("FullyManaged"),
  selfManaged("SelfManaged");

  static UpgradeMode fromValue(String value) => switch (value) {
    "FullyManaged" => .fullyManaged,
    "SelfManaged" => .selfManaged,
    _ => throw ArgumentError('Unknown UpgradeMode value: $value'),
  };
}

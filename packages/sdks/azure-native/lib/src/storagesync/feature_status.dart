import 'package:pulumi/pulumi.dart' as pulumi;

/// Offline data transfer
enum FeatureStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  on("on"),
  off("off");

  static FeatureStatus fromValue(String value) => switch (value) {
    "on" => .on,
    "off" => .off,
    _ => throw ArgumentError('Unknown FeatureStatus value: $value'),
  };
}

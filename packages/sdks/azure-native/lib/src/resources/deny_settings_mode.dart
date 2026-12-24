import 'package:pulumi/pulumi.dart' as pulumi;

/// denySettings Mode that defines denied actions.
enum DenySettingsMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  denyDelete("denyDelete"),
  denyWriteAndDelete("denyWriteAndDelete"),
  none("none");

  static DenySettingsMode fromValue(String value) => switch (value) {
    "denyDelete" => .denyDelete,
    "denyWriteAndDelete" => .denyWriteAndDelete,
    "none" => .none,
    _ => throw ArgumentError('Unknown DenySettingsMode value: $value'),
  };
}

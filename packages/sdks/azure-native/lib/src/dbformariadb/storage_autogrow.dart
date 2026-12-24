import 'package:pulumi/pulumi.dart' as pulumi;

/// Enable Storage Auto Grow.
enum StorageAutogrow(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static StorageAutogrow fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown StorageAutogrow value: $value'),
  };
}

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the zone redundant resource setting.
enum ZoneRedundant(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnable("Enable"),
  valueDisable("Disable");

  static ZoneRedundant fromValue(String value) => switch (value) {
    "Enable" => .valueEnable,
    "Disable" => .valueDisable,
    _ => throw ArgumentError('Unknown ZoneRedundant value: $value'),
  };
}

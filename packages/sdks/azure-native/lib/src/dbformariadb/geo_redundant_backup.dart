import 'package:pulumi/pulumi.dart' as pulumi;

/// Enable Geo-redundant or not for server backup.
enum GeoRedundantBackup(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static GeoRedundantBackup fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown GeoRedundantBackup value: $value'),
  };
}

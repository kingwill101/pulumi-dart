import 'package:pulumi/pulumi.dart' as pulumi;

/// Flag to show if Cross Region Restore is enabled on the Vault or not
enum CrossRegionRestore(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static CrossRegionRestore fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown CrossRegionRestore value: $value'),
  };
}

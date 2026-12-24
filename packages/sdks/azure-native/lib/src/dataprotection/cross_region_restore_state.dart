import 'package:pulumi/pulumi.dart' as pulumi;

/// CrossRegionRestore state
enum CrossRegionRestoreState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static CrossRegionRestoreState fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Enabled" => .valueEnabled,
    _ => throw ArgumentError('Unknown CrossRegionRestoreState value: $value'),
  };
}

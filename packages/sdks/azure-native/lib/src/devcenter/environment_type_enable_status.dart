import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines whether this Environment Type can be used in this Project.
enum EnvironmentTypeEnableStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static EnvironmentTypeEnableStatus fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError(
      'Unknown EnvironmentTypeEnableStatus value: $value',
    ),
  };
}

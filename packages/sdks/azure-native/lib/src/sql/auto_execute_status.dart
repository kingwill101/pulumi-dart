import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets the auto-execute status (whether to let the system execute the recommendations) of this advisor. Possible values are 'Enabled' and 'Disabled'
enum AutoExecuteStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled"),
  valueDefault("Default");

  static AutoExecuteStatus fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    "Default" => .valueDefault,
    _ => throw ArgumentError('Unknown AutoExecuteStatus value: $value'),
  };
}

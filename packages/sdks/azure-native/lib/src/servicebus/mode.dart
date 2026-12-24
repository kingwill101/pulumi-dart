import 'package:pulumi/pulumi.dart' as pulumi;

/// Setting to Enable or Disable Confidential Compute
enum Mode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled");

  static Mode fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    _ => throw ArgumentError('Unknown Mode value: $value'),
  };
}

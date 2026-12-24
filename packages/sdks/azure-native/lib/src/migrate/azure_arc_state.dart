import 'package:pulumi/pulumi.dart' as pulumi;

/// AzureArc state indicates whether to include azure arc related costs in on-premises or not.
enum AzureArcState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled"),
  unknown("Unknown");

  static AzureArcState fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    "Unknown" => .unknown,
    _ => throw ArgumentError('Unknown AzureArcState value: $value'),
  };
}

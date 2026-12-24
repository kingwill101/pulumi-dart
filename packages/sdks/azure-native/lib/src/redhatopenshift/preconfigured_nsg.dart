import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies whether subnets are pre-attached with an NSG
enum PreconfiguredNSG(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static PreconfiguredNSG fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Enabled" => .valueEnabled,
    _ => throw ArgumentError('Unknown PreconfiguredNSG value: $value'),
  };
}

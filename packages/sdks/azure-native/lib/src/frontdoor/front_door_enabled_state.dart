import 'package:pulumi/pulumi.dart' as pulumi;

/// Operational status of the Front Door load balancer. Permitted values are 'Enabled' or 'Disabled'
enum FrontDoorEnabledState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static FrontDoorEnabledState fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown FrontDoorEnabledState value: $value'),
  };
}

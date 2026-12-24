import 'package:pulumi/pulumi.dart' as pulumi;

/// The peering state.
enum ExpressRoutePeeringState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static ExpressRoutePeeringState fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Enabled" => .valueEnabled,
    _ => throw ArgumentError('Unknown ExpressRoutePeeringState value: $value'),
  };
}

import 'package:pulumi/pulumi.dart' as pulumi;

/// The state of peering.
enum ExpressRouteCircuitPeeringState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static ExpressRouteCircuitPeeringState fromValue(String value) =>
      switch (value) {
        "Disabled" => .valueDisabled,
        "Enabled" => .valueEnabled,
        _ => throw ArgumentError(
          'Unknown ExpressRouteCircuitPeeringState value: $value',
        ),
      };
}

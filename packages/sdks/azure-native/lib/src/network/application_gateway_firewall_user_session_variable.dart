import 'package:pulumi/pulumi.dart' as pulumi;

/// User Session clause variable.
enum ApplicationGatewayFirewallUserSessionVariable(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  valueClientAddr("ClientAddr"),
  valueGeoLocation("GeoLocation"),
  valueNone("None");

  static ApplicationGatewayFirewallUserSessionVariable fromValue(
    String value,
  ) => switch (value) {
    "ClientAddr" => .valueClientAddr,
    "GeoLocation" => .valueGeoLocation,
    "None" => .valueNone,
    _ => throw ArgumentError(
      'Unknown ApplicationGatewayFirewallUserSessionVariable value: $value',
    ),
  };
}

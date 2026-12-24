import 'package:pulumi/pulumi.dart' as pulumi;

/// Sets the routing preference of the SAP monitor. By default only RFC1918 traffic is routed to the customer VNET.
enum RoutingPreference(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("Default"),
  routeAll("RouteAll");

  static RoutingPreference fromValue(String value) => switch (value) {
    "Default" => .default_,
    "RouteAll" => .routeAll,
    _ => throw ArgumentError('Unknown RoutingPreference value: $value'),
  };
}

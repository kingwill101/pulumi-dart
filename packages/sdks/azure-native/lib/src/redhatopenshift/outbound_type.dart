import 'package:pulumi/pulumi.dart' as pulumi;

/// The OutboundType used for egress traffic.
enum OutboundType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLoadbalancer("Loadbalancer"),
  valueUserDefinedRouting("UserDefinedRouting");

  static OutboundType fromValue(String value) => switch (value) {
    "Loadbalancer" => .valueLoadbalancer,
    "UserDefinedRouting" => .valueUserDefinedRouting,
    _ => throw ArgumentError('Unknown OutboundType value: $value'),
  };
}

import 'package:pulumi/pulumi.dart' as pulumi;

/// Transit Option Type.
enum TransitOptionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  expressRoute("ExpressRoute"),
  gateway("Gateway"),
  peering("Peering");

  static TransitOptionType fromValue(String value) => switch (value) {
    "ExpressRoute" => .expressRoute,
    "Gateway" => .gateway,
    "Peering" => .peering,
    _ => throw ArgumentError('Unknown TransitOptionType value: $value'),
  };
}

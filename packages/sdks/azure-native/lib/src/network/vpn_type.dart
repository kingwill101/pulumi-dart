import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of this virtual network gateway.
enum VpnType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePolicyBased("PolicyBased"),
  valueRouteBased("RouteBased");

  static VpnType fromValue(String value) => switch (value) {
    "PolicyBased" => .valuePolicyBased,
    "RouteBased" => .valueRouteBased,
    _ => throw ArgumentError('Unknown VpnType value: $value'),
  };
}

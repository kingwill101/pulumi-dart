import 'package:pulumi/pulumi.dart' as pulumi;

/// The outbound (egress) routing method. This can only be set at cluster creation time and cannot be changed later. For more information see [egress outbound type](https://docs.microsoft.com/azure/aks/egress-outboundtype).
enum OutboundType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLoadBalancer("loadBalancer"),
  valueUserDefinedRouting("userDefinedRouting"),
  valueManagedNATGateway("managedNATGateway"),
  valueUserAssignedNATGateway("userAssignedNATGateway"),
  valueNone("none");

  static OutboundType fromValue(String value) => switch (value) {
    "loadBalancer" => .valueLoadBalancer,
    "userDefinedRouting" => .valueUserDefinedRouting,
    "managedNATGateway" => .valueManagedNATGateway,
    "userAssignedNATGateway" => .valueUserAssignedNATGateway,
    "none" => .valueNone,
    _ => throw ArgumentError('Unknown OutboundType value: $value'),
  };
}

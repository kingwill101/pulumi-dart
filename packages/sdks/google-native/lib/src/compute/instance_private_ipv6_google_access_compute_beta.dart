import 'package:pulumi/pulumi.dart' as pulumi;

/// The private IPv6 google access type for the VM. If not specified, use INHERIT_FROM_SUBNETWORK as default.
enum InstancePrivateIpv6GoogleAccessComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  enableBidirectionalAccessToGoogle("ENABLE_BIDIRECTIONAL_ACCESS_TO_GOOGLE"),
  enableOutboundVmAccessToGoogle("ENABLE_OUTBOUND_VM_ACCESS_TO_GOOGLE"),
  inheritFromSubnetwork("INHERIT_FROM_SUBNETWORK");

  static InstancePrivateIpv6GoogleAccessComputeBeta fromValue(String value) =>
      switch (value) {
        "ENABLE_BIDIRECTIONAL_ACCESS_TO_GOOGLE" =>
          .enableBidirectionalAccessToGoogle,
        "ENABLE_OUTBOUND_VM_ACCESS_TO_GOOGLE" =>
          .enableOutboundVmAccessToGoogle,
        "INHERIT_FROM_SUBNETWORK" => .inheritFromSubnetwork,
        _ => throw ArgumentError(
          'Unknown InstancePrivateIpv6GoogleAccessComputeBeta value: $value',
        ),
      };
}

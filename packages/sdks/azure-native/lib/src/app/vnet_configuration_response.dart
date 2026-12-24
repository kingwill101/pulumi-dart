// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration properties for apps environment to join a Virtual Network
class const VnetConfigurationResponse({
  /// CIDR notation IP range assigned to the Docker bridge, network. Must not overlap with any other provided IP ranges.
  final pulumi.Input<String?>? dockerBridgeCidr,

  /// Resource ID of a subnet for infrastructure components. Must not overlap with any other provided IP ranges.
  final pulumi.Input<String?>? infrastructureSubnetId,

  /// Boolean indicating the environment only has an internal load balancer. These environments do not have a public static IP resource. They must provide infrastructureSubnetId if enabling this property
  final pulumi.Input<bool?>? internal,

  /// IP range in CIDR notation that can be reserved for environment infrastructure IP addresses. Must not overlap with any other provided IP ranges.
  final pulumi.Input<String?>? platformReservedCidr,

  /// An IP address from the IP range defined by platformReservedCidr that will be reserved for the internal DNS server.
  final pulumi.Input<String?>? platformReservedDnsIP,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dockerBridgeCidr': ?dockerBridgeCidr,
      'infrastructureSubnetId': ?infrastructureSubnetId,
      'internal': ?internal,
      'platformReservedCidr': ?platformReservedCidr,
      'platformReservedDnsIP': ?platformReservedDnsIP,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dockerBridgeCidr: pulumi.decodeOptionalInput(
        map['dockerBridgeCidr'],
        pulumi.decodeString,
      ),
      infrastructureSubnetId: pulumi.decodeOptionalInput(
        map['infrastructureSubnetId'],
        pulumi.decodeString,
      ),
      internal: pulumi.decodeOptionalInput(map['internal'], pulumi.decodeBool),
      platformReservedCidr: pulumi.decodeOptionalInput(
        map['platformReservedCidr'],
        pulumi.decodeString,
      ),
      platformReservedDnsIP: pulumi.decodeOptionalInput(
        map['platformReservedDnsIP'],
        pulumi.decodeString,
      ),
    );
  }
}

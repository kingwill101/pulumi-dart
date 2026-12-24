// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Advance configuration for AKS networking
class const AksNetworkingConfigurationResponse({
  /// An IP address assigned to the Kubernetes DNS service. It must be within the Kubernetes service address range specified in serviceCidr.
  final pulumi.Input<String?>? dnsServiceIP,

  /// A CIDR notation IP range assigned to the Docker bridge network. It must not overlap with any Subnet IP ranges or the Kubernetes service address range.
  final pulumi.Input<String?>? dockerBridgeCidr,

  /// A CIDR notation IP range from which to assign service cluster IPs. It must not overlap with any Subnet IP ranges.
  final pulumi.Input<String?>? serviceCidr,

  /// Virtual network subnet resource ID the compute nodes belong to
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsServiceIP': ?dnsServiceIP,
      'dockerBridgeCidr': ?dockerBridgeCidr,
      'serviceCidr': ?serviceCidr,
      'subnetId': ?subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsServiceIP: pulumi.decodeOptionalInput(
        map['dnsServiceIP'],
        pulumi.decodeString,
      ),
      dockerBridgeCidr: pulumi.decodeOptionalInput(
        map['dockerBridgeCidr'],
        pulumi.decodeString,
      ),
      serviceCidr: pulumi.decodeOptionalInput(
        map['serviceCidr'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
    );
  }
}

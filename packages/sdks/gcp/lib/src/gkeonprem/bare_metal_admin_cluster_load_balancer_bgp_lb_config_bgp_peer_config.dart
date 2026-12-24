// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BareMetalAdminClusterLoadBalancerBgpLbConfigBgpPeerConfig({
  /// (Optional)
  final pulumi.Input<int?>? asn,

  /// The IP address of the control plane node that
  /// connects to the external peer.
  final pulumi.Input<List<String>?>? controlPlaneNodes,

  /// (Optional)
  final pulumi.Input<String?>? ipAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asn': ?asn,
      'controlPlaneNodes': ?controlPlaneNodes,
      'ipAddress': ?ipAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asn: pulumi.decodeOptionalInput(map['asn'], pulumi.decodeInt),
      controlPlaneNodes: pulumi.decodeOptionalInput(
        map['controlPlaneNodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
    );
  }
}

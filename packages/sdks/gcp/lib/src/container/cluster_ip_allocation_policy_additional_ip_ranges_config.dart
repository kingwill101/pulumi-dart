// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterIpAllocationPolicyAdditionalIpRangesConfig({
  /// List of secondary ranges names within this subnetwork that can be used for pod IPs.
  final pulumi.Input<List<String>?>? podIpv4RangeNames,

  /// Status of the subnetwork. Additional subnet with DRAINING status will not be selected during new node pool creation
  /// Accepted values are:
  /// * `ACTIVE`: ACTIVE status indicates that the subnet is available for new node pool creation.
  /// * `DRAINING`: DRAINING status indicates that the subnet is not used for new node pool creation.
  final pulumi.Input<String?>? status,

  /// Name of the subnetwork. This can be the full path of the subnetwork or just the name.
  required final pulumi.Input<String> subnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'podIpv4RangeNames': ?podIpv4RangeNames,
      'status': ?status,
      'subnetwork': subnetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      podIpv4RangeNames: pulumi.decodeOptionalInput(
        map['podIpv4RangeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      subnetwork: pulumi.decodeInput(map['subnetwork'], pulumi.decodeString),
    );
  }
}

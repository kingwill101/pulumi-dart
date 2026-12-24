// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterIpAllocationPolicyAdditionalIpRangesConfig({
  /// List of secondary ranges names within this subnetwork that can be used for pod IPs.
  required final pulumi.Input<List<String>> podIpv4RangeNames,

  /// Status of the subnetwork, If in draining status, subnet will not be selected for new node pools.
  required final pulumi.Input<String> status,

  /// Name of the subnetwork. This can be the full path of the subnetwork or just the name.
  required final pulumi.Input<String> subnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'podIpv4RangeNames': podIpv4RangeNames,
      'status': status,
      'subnetwork': subnetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      podIpv4RangeNames: pulumi.decodeInput(
        map['podIpv4RangeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      subnetwork: pulumi.decodeInput(map['subnetwork'], pulumi.decodeString),
    );
  }
}

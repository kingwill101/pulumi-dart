// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterNetworkConfig({
  /// The name of the allocated IP range for the private IP AlloyDB cluster. For example: "google-managed-services-default".
  /// If set, the instance IPs for this cluster will be created in the allocated range.
  final pulumi.Input<String?>? allocatedIpRange,

  /// The resource link for the VPC network in which cluster resources are created and from which they are accessible via Private IP. The network must belong to the same project as the cluster.
  /// It is specified in the form: "projects/{projectNumber}/global/networks/{network_id}".
  final pulumi.Input<String?>? network,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedIpRange': ?allocatedIpRange,
      'network': ?network,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedIpRange: pulumi.decodeOptionalInput(
        map['allocatedIpRange'],
        pulumi.decodeString,
      ),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
    );
  }
}

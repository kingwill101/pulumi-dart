// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of a management cluster
class const ManagementClusterResponse({
  /// The identity
  required final pulumi.Input<int> clusterId,

  /// The cluster size
  final pulumi.Input<int?>? clusterSize,

  /// The hosts
  final pulumi.Input<List<String>?>? hosts,

  /// The state of the cluster provisioning
  required final pulumi.Input<String> provisioningState,

  /// Name of the vsan datastore associated with the cluster
  final pulumi.Input<String?>? vsanDatastoreName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'clusterSize': ?clusterSize,
      'hosts': ?hosts,
      'provisioningState': provisioningState,
      'vsanDatastoreName': ?vsanDatastoreName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeInt),
      clusterSize: pulumi.decodeOptionalInput(
        map['clusterSize'],
        pulumi.decodeInt,
      ),
      hosts: pulumi.decodeOptionalInput(
        map['hosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      vsanDatastoreName: pulumi.decodeOptionalInput(
        map['vsanDatastoreName'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of a management cluster
class const ManagementCluster({
  /// The cluster size
  final pulumi.Input<int?>? clusterSize,

  /// The hosts
  final pulumi.Input<List<String>?>? hosts,

  /// Name of the vsan datastore associated with the cluster
  final pulumi.Input<String?>? vsanDatastoreName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterSize': ?clusterSize,
      'hosts': ?hosts,
      'vsanDatastoreName': ?vsanDatastoreName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterSize: pulumi.decodeOptionalInput(
        map['clusterSize'],
        pulumi.decodeInt,
      ),
      hosts: pulumi.decodeOptionalInput(
        map['hosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vsanDatastoreName: pulumi.decodeOptionalInput(
        map['vsanDatastoreName'],
        pulumi.decodeString,
      ),
    );
  }
}

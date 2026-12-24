// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Cluster resources.
class const ClusterState({
  /// The count of the Azure VMware Solution Cluster nodes.
  final pulumi.Input<int?>? clusterNodeCount,

  /// A number that identifies this Cluster in its Azure VMware Solution Private Cloud.
  final pulumi.Input<int?>? clusterNumber,

  /// A list of hosts in the Azure VMware Solution Cluster.
  final pulumi.Input<List<String>?>? hosts,

  /// The name which should be used for this Azure VMware Solution Cluster. Changing this forces a new Azure VMware Solution Cluster to be created.
  final pulumi.Input<String?>? name,

  /// The Cluster SKU to use. Possible values are `av20`, `av36`, `av36t`, `av36p`, `av48`, `av48t`, `av36pt`, `av52`, `av52t`, and `av64`. Changing this forces a new Azure VMware Solution Cluster to be created.
  final pulumi.Input<String?>? skuName,

  /// The ID of the Azure VMware Solution Private Cloud in which to create this Cluster. Changing this forces a new Azure VMware Solution Cluster to be created.
  final pulumi.Input<String?>? vmwareCloudId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterNodeCount': ?clusterNodeCount,
      'clusterNumber': ?clusterNumber,
      'hosts': ?hosts,
      'name': ?name,
      'skuName': ?skuName,
      'vmwareCloudId': ?vmwareCloudId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterNodeCount: pulumi.decodeOptionalInput(
        map['clusterNodeCount'],
        pulumi.decodeInt,
      ),
      clusterNumber: pulumi.decodeOptionalInput(
        map['clusterNumber'],
        pulumi.decodeInt,
      ),
      hosts: pulumi.decodeOptionalInput(
        map['hosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      skuName: pulumi.decodeOptionalInput(map['skuName'], pulumi.decodeString),
      vmwareCloudId: pulumi.decodeOptionalInput(
        map['vmwareCloudId'],
        pulumi.decodeString,
      ),
    );
  }
}

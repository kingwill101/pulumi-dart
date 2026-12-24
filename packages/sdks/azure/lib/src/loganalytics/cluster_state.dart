// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_identity.dart';

/// Input properties used for looking up and filtering Cluster resources.
class const ClusterState({
  /// The GUID of the cluster.
  final pulumi.Input<String?>? clusterId,

  /// An `identity` block as defined below. Changing this forces a new Log Analytics Cluster to be created.
  final pulumi.Input<ClusterIdentity?>? identity,

  /// The Azure Region where the Log Analytics Cluster should exist. Changing this forces a new Log Analytics Cluster to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Log Analytics Cluster. Changing this forces a new Log Analytics Cluster to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Log Analytics Cluster should exist. Changing this forces a new Log Analytics Cluster to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The capacity of the Log Analytics Cluster is specified in GB/day. Possible values include `100`, `200`, `300`, `400`, `500`, `1000`, `2000`, `5000`, `10000`, `25000`, or `50000`. Defaults to `100`.
  ///
  /// &gt; **Note:** The cluster capacity must start at 100 GB and can be set to 500, 1000, 2000 or 5000 GB/day. For more information on cluster costs, see [Dedicated clusters](https://docs.microsoft.com/en-us/azure/azure-monitor/logs/cost-logs#dedicated-clusters).
  final pulumi.Input<int?>? sizeGb,

  /// A mapping of tags which should be assigned to the Log Analytics Cluster.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': ?clusterId,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'sizeGb': ?sizeGb,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ClusterIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sizeGb: pulumi.decodeOptionalInput(map['sizeGb'], pulumi.decodeInt),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

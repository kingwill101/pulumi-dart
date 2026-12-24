// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of a Garnet cache cluster.
class const GarnetClusterResourceProperties({
  /// Allocation state of the cluster and data center resources. Active implies the virtual machines of the cluster are allocated, deallocated implies virtual machines and resources are deallocated.
  final pulumi.Input<dynamic>? allocationState,

  /// If the data center has Availability Zone support, apply it to the Virtual Machine ScaleSet that host the garnet cluster virtual machines.
  final pulumi.Input<bool?>? availabilityZone,

  /// Type of the cluster. If set to Production, some operations might not be permitted on cluster.
  final pulumi.Input<dynamic>? clusterType,

  /// Extensions to be added or updated on cluster.
  final pulumi.Input<List<String>?>? extensions,

  /// Number of nodes.
  final pulumi.Input<int?>? nodeCount,

  /// Virtual Machine SKU used for clusters. Default value is Standard_DS14_v2.
  final pulumi.Input<String?>? nodeSku,

  /// Number of copies of data maintained by the cluster.
  final pulumi.Input<int?>? replicationFactor,

  /// Resource id of a subnet that this cluster's management service should have its network interface attached to. The subnet must be routable to all subnets that will be delegated to data centers. The resource id must be of the form '/subscriptions/&lt;subscription id&gt;/resourceGroups/&lt;resource group&gt;/providers/Microsoft.Network/virtualNetworks/&lt;virtual network&gt;/subnets/&lt;subnet&gt;'
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationState': ?allocationState,
      'availabilityZone': ?availabilityZone,
      'clusterType': ?clusterType,
      'extensions': ?extensions,
      'nodeCount': ?nodeCount,
      'nodeSku': ?nodeSku,
      'replicationFactor': ?replicationFactor,
      'subnetId': ?subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationState: pulumi.decodeOptionalInput(
        map['allocationState'],
        (value) => value,
      ),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeBool,
      ),
      clusterType: pulumi.decodeOptionalInput(
        map['clusterType'],
        (value) => value,
      ),
      extensions: pulumi.decodeOptionalInput(
        map['extensions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      nodeCount: pulumi.decodeOptionalInput(map['nodeCount'], pulumi.decodeInt),
      nodeSku: pulumi.decodeOptionalInput(map['nodeSku'], pulumi.decodeString),
      replicationFactor: pulumi.decodeOptionalInput(
        map['replicationFactor'],
        pulumi.decodeInt,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
    );
  }
}

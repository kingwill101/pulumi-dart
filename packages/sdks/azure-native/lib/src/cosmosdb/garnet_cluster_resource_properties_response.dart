// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';
import 'garnet_cluster_resource_properties_end_points_item_response.dart';

/// Properties of a Garnet cache cluster.
class const GarnetClusterResourcePropertiesResponse({
  /// Allocation state of the cluster and data center resources. Active implies the virtual machines of the cluster are allocated, deallocated implies virtual machines and resources are deallocated.
  final pulumi.Input<String?>? allocationState,

  /// If the data center has Availability Zone support, apply it to the Virtual Machine ScaleSet that host the garnet cluster virtual machines.
  final pulumi.Input<bool?>? availabilityZone,

  /// Type of the cluster. If set to Production, some operations might not be permitted on cluster.
  final pulumi.Input<String?>? clusterType,

  /// Endpoints for clients to connect to the cluster.
  required final pulumi.Input<
    List<GarnetClusterResourcePropertiesEndPointsItemResponse>
  >
  endPoints,

  /// Extensions to be added or updated on cluster.
  final pulumi.Input<List<String>?>? extensions,

  /// Number of nodes.
  final pulumi.Input<int?>? nodeCount,

  /// Virtual Machine SKU used for clusters. Default value is Standard_DS14_v2.
  final pulumi.Input<String?>? nodeSku,

  /// Error related to resource provisioning.
  final pulumi.Input<ErrorDetailResponse?>? provisionError,

  /// The provisioning state of the resource.
  required final pulumi.Input<String> provisioningState,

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
      'endPoints':
          pulumi.Input.mapInputValue<
            List<GarnetClusterResourcePropertiesEndPointsItemResponse>,
            List<Map<String, dynamic>>
          >(
            endPoints,
            (value) =>
                pulumi.Input.encodeList<
                  GarnetClusterResourcePropertiesEndPointsItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'extensions': ?extensions,
      'nodeCount': ?nodeCount,
      'nodeSku': ?nodeSku,
      'provisionError':
          ?pulumi.Input.mapOptionalInputValue<
            ErrorDetailResponse,
            Map<String, dynamic>
          >(provisionError, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'replicationFactor': ?replicationFactor,
      'subnetId': ?subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationState: pulumi.decodeOptionalInput(
        map['allocationState'],
        pulumi.decodeString,
      ),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeBool,
      ),
      clusterType: pulumi.decodeOptionalInput(
        map['clusterType'],
        pulumi.decodeString,
      ),
      endPoints: pulumi.decodeInput(
        map['endPoints'],
        (value) => pulumi.decodeObjectList(
          value,
          GarnetClusterResourcePropertiesEndPointsItemResponse.fromMap,
        ),
      ),
      extensions: pulumi.decodeOptionalInput(
        map['extensions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      nodeCount: pulumi.decodeOptionalInput(map['nodeCount'], pulumi.decodeInt),
      nodeSku: pulumi.decodeOptionalInput(map['nodeSku'], pulumi.decodeString),
      provisionError: pulumi.decodeOptionalObjectInput(
        map['provisionError'],
        ErrorDetailResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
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

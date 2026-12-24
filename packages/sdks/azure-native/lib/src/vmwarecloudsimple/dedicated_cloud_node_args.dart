// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku.dart';

/// {@template pulumi_vmwarecloudsimple_dedicated_cloud_node_args_doc}
/// The set of arguments for DedicatedCloudNode.
/// {@endtemplate}
/// {@macro pulumi_vmwarecloudsimple_dedicated_cloud_node_args_doc}
class const DedicatedCloudNodeArgs({
  /// Availability Zone id, e.g. "az1"
  required final pulumi.Input<String> availabilityZoneId,

  /// dedicated cloud node name
  final pulumi.Input<String?>? dedicatedCloudNodeName,

  /// SKU's id
  required final pulumi.Input<String> id,

  /// Azure region
  final pulumi.Input<String?>? location,

  /// SKU's name
  required final pulumi.Input<String> name,

  /// count of nodes to create
  required final pulumi.Input<int> nodesCount,

  /// Placement Group id, e.g. "n1"
  required final pulumi.Input<String> placementGroupId,

  /// purchase id
  required final pulumi.Input<String> purchaseId,

  /// The name of the resource group
  required final pulumi.Input<String> resourceGroupName,

  /// Dedicated Cloud Nodes SKU
  final pulumi.Input<Sku?>? sku,

  /// Dedicated Cloud Nodes tags
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZoneId': availabilityZoneId,
      'dedicatedCloudNodeName': ?dedicatedCloudNodeName,
      'id': id,
      'location': ?location,
      'name': name,
      'nodesCount': nodesCount,
      'placementGroupId': placementGroupId,
      'purchaseId': purchaseId,
      'resourceGroupName': resourceGroupName,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZoneId: pulumi.decodeInput(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      dedicatedCloudNodeName: pulumi.decodeOptionalInput(
        map['dedicatedCloudNodeName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nodesCount: pulumi.decodeInput(map['nodesCount'], pulumi.decodeInt),
      placementGroupId: pulumi.decodeInput(
        map['placementGroupId'],
        pulumi.decodeString,
      ),
      purchaseId: pulumi.decodeInput(map['purchaseId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

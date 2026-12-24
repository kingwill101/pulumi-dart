// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of dedicated cloud node
class const DedicatedCloudNodePropertiesResponse({
  /// Availability Zone id, e.g. "az1"
  required final pulumi.Input<String> availabilityZoneId,

  /// Availability Zone name, e.g. "Availability Zone 1"
  required final pulumi.Input<String> availabilityZoneName,

  /// VMWare Cloud Rack Name
  required final pulumi.Input<String> cloudRackName,

  /// date time the resource was created
  required final pulumi.Input<String> created,

  /// SKU's id
  required final pulumi.Input<String> id,

  /// SKU's name
  required final pulumi.Input<String> name,

  /// count of nodes to create
  required final pulumi.Input<int> nodesCount,

  /// Placement Group id, e.g. "n1"
  required final pulumi.Input<String> placementGroupId,

  /// Placement Name, e.g. "Placement Group 1"
  required final pulumi.Input<String> placementGroupName,

  /// Private Cloud Id
  required final pulumi.Input<String> privateCloudId,

  /// Resource Pool Name
  required final pulumi.Input<String> privateCloudName,

  /// The provisioning status of the resource
  required final pulumi.Input<String> provisioningState,

  /// purchase id
  required final pulumi.Input<String> purchaseId,

  /// Node status, indicates is private cloud set up on this node or not
  required final pulumi.Input<String> status,

  /// VMWare Cluster Name
  required final pulumi.Input<String> vmwareClusterName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZoneId': availabilityZoneId,
      'availabilityZoneName': availabilityZoneName,
      'cloudRackName': cloudRackName,
      'created': created,
      'id': id,
      'name': name,
      'nodesCount': nodesCount,
      'placementGroupId': placementGroupId,
      'placementGroupName': placementGroupName,
      'privateCloudId': privateCloudId,
      'privateCloudName': privateCloudName,
      'provisioningState': provisioningState,
      'purchaseId': purchaseId,
      'status': status,
      'vmwareClusterName': vmwareClusterName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZoneId: pulumi.decodeInput(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      availabilityZoneName: pulumi.decodeInput(
        map['availabilityZoneName'],
        pulumi.decodeString,
      ),
      cloudRackName: pulumi.decodeInput(
        map['cloudRackName'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeInput(map['created'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nodesCount: pulumi.decodeInput(map['nodesCount'], pulumi.decodeInt),
      placementGroupId: pulumi.decodeInput(
        map['placementGroupId'],
        pulumi.decodeString,
      ),
      placementGroupName: pulumi.decodeInput(
        map['placementGroupName'],
        pulumi.decodeString,
      ),
      privateCloudId: pulumi.decodeInput(
        map['privateCloudId'],
        pulumi.decodeString,
      ),
      privateCloudName: pulumi.decodeInput(
        map['privateCloudName'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      purchaseId: pulumi.decodeInput(map['purchaseId'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      vmwareClusterName: pulumi.decodeInput(
        map['vmwareClusterName'],
        pulumi.decodeString,
      ),
    );
  }
}

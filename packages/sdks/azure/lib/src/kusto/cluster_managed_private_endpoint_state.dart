// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ClusterManagedPrivateEndpoint resources.
class const ClusterManagedPrivateEndpointState({
  /// The name of the Kusto Cluster. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? clusterName,

  /// The group id in which the managed private endpoint is created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? groupId,

  /// The name of the Managed Private Endpoints to create. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ARM resource ID of the resource for which the managed private endpoint is created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? privateLinkResourceId,

  /// The region of the resource to which the managed private endpoint is created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? privateLinkResourceRegion,

  /// The user request message.
  final pulumi.Input<String?>? requestMessage,

  /// Specifies the Resource Group where the Kusto Cluster should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': ?clusterName,
      'groupId': ?groupId,
      'name': ?name,
      'privateLinkResourceId': ?privateLinkResourceId,
      'privateLinkResourceRegion': ?privateLinkResourceRegion,
      'requestMessage': ?requestMessage,
      'resourceGroupName': ?resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      groupId: pulumi.decodeOptionalInput(map['groupId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateLinkResourceId: pulumi.decodeOptionalInput(
        map['privateLinkResourceId'],
        pulumi.decodeString,
      ),
      privateLinkResourceRegion: pulumi.decodeOptionalInput(
        map['privateLinkResourceRegion'],
        pulumi.decodeString,
      ),
      requestMessage: pulumi.decodeOptionalInput(
        map['requestMessage'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

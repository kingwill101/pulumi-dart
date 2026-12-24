// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kusto_managed_private_endpoint_args_doc}
/// The set of arguments for ManagedPrivateEndpoint.
/// {@endtemplate}
/// {@macro pulumi_kusto_managed_private_endpoint_args_doc}
class const ManagedPrivateEndpointArgs({
  /// The name of the Kusto cluster.
  required final pulumi.Input<String> clusterName,

  /// The groupId in which the managed private endpoint is created.
  required final pulumi.Input<String> groupId,

  /// The name of the managed private endpoint.
  final pulumi.Input<String?>? managedPrivateEndpointName,

  /// The ARM resource ID of the resource for which the managed private endpoint is created.
  required final pulumi.Input<String> privateLinkResourceId,

  /// The region of the resource to which the managed private endpoint is created.
  final pulumi.Input<String?>? privateLinkResourceRegion,

  /// The user request message.
  final pulumi.Input<String?>? requestMessage,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'groupId': groupId,
      'managedPrivateEndpointName': ?managedPrivateEndpointName,
      'privateLinkResourceId': privateLinkResourceId,
      'privateLinkResourceRegion': ?privateLinkResourceRegion,
      'requestMessage': ?requestMessage,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeString),
      managedPrivateEndpointName: pulumi.decodeOptionalInput(
        map['managedPrivateEndpointName'],
        pulumi.decodeString,
      ),
      privateLinkResourceId: pulumi.decodeInput(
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
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dashboard_managed_private_endpoint_args_doc}
/// The set of arguments for ManagedPrivateEndpoint.
/// {@endtemplate}
/// {@macro pulumi_dashboard_managed_private_endpoint_args_doc}
class const ManagedPrivateEndpointArgs({
  /// The group Ids of the managed private endpoint.
  final pulumi.Input<List<String>?>? groupIds,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The managed private endpoint name of Azure Managed Grafana.
  final pulumi.Input<String?>? managedPrivateEndpointName,

  /// The ARM resource ID of the resource for which the managed private endpoint is pointing to.
  final pulumi.Input<String?>? privateLinkResourceId,

  /// The region of the resource to which the managed private endpoint is pointing to.
  final pulumi.Input<String?>? privateLinkResourceRegion,

  /// The URL of the data store behind the private link service. It would be the URL in the Grafana data source configuration page without the protocol and port.
  final pulumi.Input<String?>? privateLinkServiceUrl,

  /// User input request message of the managed private endpoint.
  final pulumi.Input<String?>? requestMessage,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The workspace name of Azure Managed Grafana.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupIds': ?groupIds,
      'location': ?location,
      'managedPrivateEndpointName': ?managedPrivateEndpointName,
      'privateLinkResourceId': ?privateLinkResourceId,
      'privateLinkResourceRegion': ?privateLinkResourceRegion,
      'privateLinkServiceUrl': ?privateLinkServiceUrl,
      'requestMessage': ?requestMessage,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupIds: pulumi.decodeOptionalInput(
        map['groupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedPrivateEndpointName: pulumi.decodeOptionalInput(
        map['managedPrivateEndpointName'],
        pulumi.decodeString,
      ),
      privateLinkResourceId: pulumi.decodeOptionalInput(
        map['privateLinkResourceId'],
        pulumi.decodeString,
      ),
      privateLinkResourceRegion: pulumi.decodeOptionalInput(
        map['privateLinkResourceRegion'],
        pulumi.decodeString,
      ),
      privateLinkServiceUrl: pulumi.decodeOptionalInput(
        map['privateLinkServiceUrl'],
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
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}

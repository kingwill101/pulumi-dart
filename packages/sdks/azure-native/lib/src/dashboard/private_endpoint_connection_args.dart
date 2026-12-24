// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_link_service_connection_state.dart';

/// {@template pulumi_dashboard_private_endpoint_connection_args_doc}
/// The set of arguments for PrivateEndpointConnection.
/// {@endtemplate}
/// {@macro pulumi_dashboard_private_endpoint_connection_args_doc}
class const PrivateEndpointConnectionArgs({
  /// The private endpoint connection group ids.
  final pulumi.Input<List<String>?>? groupIds,

  /// The private endpoint connection name of Azure Managed Grafana.
  final pulumi.Input<String?>? privateEndpointConnectionName,

  /// A collection of information about the state of the connection between service consumer and provider.
  required final pulumi.Input<PrivateLinkServiceConnectionState>
  privateLinkServiceConnectionState,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The workspace name of Azure Managed Grafana.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupIds': ?groupIds,
      'privateEndpointConnectionName': ?privateEndpointConnectionName,
      'privateLinkServiceConnectionState':
          pulumi.Input.mapInputValue<
            PrivateLinkServiceConnectionState,
            Map<String, dynamic>
          >(privateLinkServiceConnectionState, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupIds: pulumi.decodeOptionalInput(
        map['groupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      privateEndpointConnectionName: pulumi.decodeOptionalInput(
        map['privateEndpointConnectionName'],
        pulumi.decodeString,
      ),
      privateLinkServiceConnectionState: pulumi.decodeObjectInput(
        map['privateLinkServiceConnectionState'],
        PrivateLinkServiceConnectionState.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}

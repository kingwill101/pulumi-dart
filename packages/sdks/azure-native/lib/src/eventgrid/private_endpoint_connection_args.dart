// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_state.dart';
import 'private_endpoint.dart';

/// {@template pulumi_eventgrid_private_endpoint_connection_args_doc}
/// The set of arguments for PrivateEndpointConnection.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_private_endpoint_connection_args_doc}
class const PrivateEndpointConnectionArgs({
  /// GroupIds from the private link service resource.
  final pulumi.Input<List<String>?>? groupIds,

  /// The name of the parent resource (namely, either, the topic name, domain name, or partner namespace name or namespace name).
  required final pulumi.Input<String> parentName,

  /// The type of the parent resource. This can be either \'topics\', \'domains\', or \'partnerNamespaces\' or \'namespaces\'.
  required final pulumi.Input<String> parentType,

  /// The Private Endpoint resource for this Connection.
  final pulumi.Input<PrivateEndpoint?>? privateEndpoint,

  /// The name of the private endpoint connection connection.
  final pulumi.Input<String?>? privateEndpointConnectionName,

  /// Details about the state of the connection.
  final pulumi.Input<ConnectionState?>? privateLinkServiceConnectionState,

  /// Provisioning state of the Private Endpoint Connection.
  final pulumi.Input<dynamic>? provisioningState,

  /// The name of the resource group within the user's subscription.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupIds': ?groupIds,
      'parentName': parentName,
      'parentType': parentType,
      'privateEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateEndpoint,
            Map<String, dynamic>
          >(privateEndpoint, (value) => value.toMap()),
      'privateEndpointConnectionName': ?privateEndpointConnectionName,
      'privateLinkServiceConnectionState':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionState,
            Map<String, dynamic>
          >(privateLinkServiceConnectionState, (value) => value.toMap()),
      'provisioningState': ?provisioningState,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupIds: pulumi.decodeOptionalInput(
        map['groupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      parentName: pulumi.decodeInput(map['parentName'], pulumi.decodeString),
      parentType: pulumi.decodeInput(map['parentType'], pulumi.decodeString),
      privateEndpoint: pulumi.decodeOptionalObjectInput(
        map['privateEndpoint'],
        PrivateEndpoint.fromMap,
      ),
      privateEndpointConnectionName: pulumi.decodeOptionalInput(
        map['privateEndpointConnectionName'],
        pulumi.decodeString,
      ),
      privateLinkServiceConnectionState: pulumi.decodeOptionalObjectInput(
        map['privateLinkServiceConnectionState'],
        ConnectionState.fromMap,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

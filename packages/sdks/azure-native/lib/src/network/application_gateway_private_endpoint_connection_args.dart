// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_link_service_connection_state.dart';

/// {@template pulumi_network_application_gateway_private_endpoint_connection_args_doc}
/// The set of arguments for ApplicationGatewayPrivateEndpointConnection.
/// {@endtemplate}
/// {@macro pulumi_network_application_gateway_private_endpoint_connection_args_doc}
class const ApplicationGatewayPrivateEndpointConnectionArgs({
  /// The name of the application gateway.
  required final pulumi.Input<String> applicationGatewayName,

  /// The name of the application gateway private endpoint connection.
  final pulumi.Input<String?>? connectionName,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of the private endpoint connection on an application gateway.
  final pulumi.Input<String?>? name,

  /// A collection of information about the state of the connection between service consumer and provider.
  final pulumi.Input<PrivateLinkServiceConnectionState?>?
  privateLinkServiceConnectionState,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationGatewayName': applicationGatewayName,
      'connectionName': ?connectionName,
      'id': ?id,
      'name': ?name,
      'privateLinkServiceConnectionState':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateLinkServiceConnectionState,
            Map<String, dynamic>
          >(privateLinkServiceConnectionState, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationGatewayName: pulumi.decodeInput(
        map['applicationGatewayName'],
        pulumi.decodeString,
      ),
      connectionName: pulumi.decodeOptionalInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateLinkServiceConnectionState: pulumi.decodeOptionalObjectInput(
        map['privateLinkServiceConnectionState'],
        PrivateLinkServiceConnectionState.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

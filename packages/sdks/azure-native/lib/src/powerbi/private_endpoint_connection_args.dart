// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_state.dart';
import 'private_endpoint.dart';

/// {@template pulumi_powerbi_private_endpoint_connection_args_doc}
/// The set of arguments for PrivateEndpointConnection.
/// {@endtemplate}
/// {@macro pulumi_powerbi_private_endpoint_connection_args_doc}
class const PrivateEndpointConnectionArgs({
  /// The name of the Azure resource.
  required final pulumi.Input<String> azureResourceName,

  /// Specifies the private endpoint.
  final pulumi.Input<PrivateEndpoint?>? privateEndpoint,

  /// The name of the private endpoint.
  final pulumi.Input<String?>? privateEndpointName,

  /// Specifies the connection state.
  final pulumi.Input<ConnectionState?>? privateLinkServiceConnectionState,

  /// Provisioning state of the Private Endpoint Connection.
  final pulumi.Input<dynamic>? provisioningState,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureResourceName': azureResourceName,
      'privateEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateEndpoint,
            Map<String, dynamic>
          >(privateEndpoint, (value) => value.toMap()),
      'privateEndpointName': ?privateEndpointName,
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
      azureResourceName: pulumi.decodeInput(
        map['azureResourceName'],
        pulumi.decodeString,
      ),
      privateEndpoint: pulumi.decodeOptionalObjectInput(
        map['privateEndpoint'],
        PrivateEndpoint.fromMap,
      ),
      privateEndpointName: pulumi.decodeOptionalInput(
        map['privateEndpointName'],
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

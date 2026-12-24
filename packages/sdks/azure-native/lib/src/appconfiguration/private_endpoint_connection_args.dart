// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint.dart';
import 'private_link_service_connection_state.dart';

/// {@template pulumi_appconfiguration_private_endpoint_connection_args_doc}
/// The set of arguments for PrivateEndpointConnection.
/// {@endtemplate}
/// {@macro pulumi_appconfiguration_private_endpoint_connection_args_doc}
class const PrivateEndpointConnectionArgs({
  /// The name of the configuration store.
  required final pulumi.Input<String> configStoreName,

  /// The resource of private endpoint.
  final pulumi.Input<PrivateEndpoint?>? privateEndpoint,

  /// Private endpoint connection name
  final pulumi.Input<String?>? privateEndpointConnectionName,

  /// A collection of information about the state of the connection between service consumer and provider.
  required final pulumi.Input<PrivateLinkServiceConnectionState>
  privateLinkServiceConnectionState,

  /// The name of the resource group to which the container registry belongs.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configStoreName': configStoreName,
      'privateEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateEndpoint,
            Map<String, dynamic>
          >(privateEndpoint, (value) => value.toMap()),
      'privateEndpointConnectionName': ?privateEndpointConnectionName,
      'privateLinkServiceConnectionState':
          pulumi.Input.mapInputValue<
            PrivateLinkServiceConnectionState,
            Map<String, dynamic>
          >(privateLinkServiceConnectionState, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configStoreName: pulumi.decodeInput(
        map['configStoreName'],
        pulumi.decodeString,
      ),
      privateEndpoint: pulumi.decodeOptionalObjectInput(
        map['privateEndpoint'],
        PrivateEndpoint.fromMap,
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
    );
  }
}

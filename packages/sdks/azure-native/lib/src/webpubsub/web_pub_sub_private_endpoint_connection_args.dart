// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint.dart';
import 'private_link_service_connection_state.dart';

/// {@template pulumi_webpubsub_web_pub_sub_private_endpoint_connection_args_doc}
/// The set of arguments for WebPubSubPrivateEndpointConnection.
/// {@endtemplate}
/// {@macro pulumi_webpubsub_web_pub_sub_private_endpoint_connection_args_doc}
class const WebPubSubPrivateEndpointConnectionArgs({
  /// Private endpoint
  final pulumi.Input<PrivateEndpoint?>? privateEndpoint,

  /// The name of the private endpoint connection associated with the Azure resource.
  final pulumi.Input<String?>? privateEndpointConnectionName,

  /// Connection state of the private endpoint connection
  final pulumi.Input<PrivateLinkServiceConnectionState?>?
  privateLinkServiceConnectionState,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the resource.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateEndpoint,
            Map<String, dynamic>
          >(privateEndpoint, (value) => value.toMap()),
      'privateEndpointConnectionName': ?privateEndpointConnectionName,
      'privateLinkServiceConnectionState':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateLinkServiceConnectionState,
            Map<String, dynamic>
          >(privateLinkServiceConnectionState, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
        PrivateLinkServiceConnectionState.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}

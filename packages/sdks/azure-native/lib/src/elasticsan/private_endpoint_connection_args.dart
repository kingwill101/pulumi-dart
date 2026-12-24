// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_link_service_connection_state.dart';

/// {@template pulumi_elasticsan_private_endpoint_connection_args_doc}
/// The set of arguments for PrivateEndpointConnection.
/// {@endtemplate}
/// {@macro pulumi_elasticsan_private_endpoint_connection_args_doc}
class const PrivateEndpointConnectionArgs({
  /// The name of the ElasticSan.
  required final pulumi.Input<String> elasticSanName,

  /// List of resources private endpoint is mapped
  final pulumi.Input<List<String>?>? groupIds,

  /// The name of the Private Endpoint connection.
  final pulumi.Input<String?>? privateEndpointConnectionName,

  /// Private Link Service Connection State.
  required final pulumi.Input<PrivateLinkServiceConnectionState>
  privateLinkServiceConnectionState,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elasticSanName': elasticSanName,
      'groupIds': ?groupIds,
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
      elasticSanName: pulumi.decodeInput(
        map['elasticSanName'],
        pulumi.decodeString,
      ),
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
    );
  }
}

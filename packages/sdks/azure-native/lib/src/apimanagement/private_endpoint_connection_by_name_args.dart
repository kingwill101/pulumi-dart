// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint_connection_request_properties.dart';

/// {@template pulumi_apimanagement_private_endpoint_connection_by_name_args_doc}
/// The set of arguments for PrivateEndpointConnectionByName.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_private_endpoint_connection_by_name_args_doc}
class const PrivateEndpointConnectionByNameArgs({
  /// Private Endpoint Connection Resource Id.
  final pulumi.Input<String?>? id,

  /// Name of the private endpoint connection.
  final pulumi.Input<String?>? privateEndpointConnectionName,

  /// The connection state of the private endpoint connection.
  final pulumi.Input<PrivateEndpointConnectionRequestProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'privateEndpointConnectionName': ?privateEndpointConnectionName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateEndpointConnectionRequestProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      privateEndpointConnectionName: pulumi.decodeOptionalInput(
        map['privateEndpointConnectionName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        PrivateEndpointConnectionRequestProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}

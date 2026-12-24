// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_private_link_service_private_endpoint_connection_args_doc}
/// Arguments for getPrivateLinkServicePrivateEndpointConnection.
/// {@endtemplate}
/// {@macro pulumi_network_get_private_link_service_private_endpoint_connection_args_doc}
class const GetPrivateLinkServicePrivateEndpointConnectionArgs({
  /// Expands referenced resources.
  final pulumi.Input<String?>? expand,

  /// The name of the private end point connection.
  required final pulumi.Input<String> peConnectionName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the private link service.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'peConnectionName': peConnectionName,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      peConnectionName: pulumi.decodeInput(
        map['peConnectionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}

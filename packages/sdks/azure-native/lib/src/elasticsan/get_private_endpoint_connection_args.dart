// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_elasticsan_get_private_endpoint_connection_args_doc}
/// Arguments for getPrivateEndpointConnection.
/// {@endtemplate}
/// {@macro pulumi_elasticsan_get_private_endpoint_connection_args_doc}
class const GetPrivateEndpointConnectionArgs({
  /// The name of the ElasticSan.
  required final pulumi.Input<String> elasticSanName,

  /// The name of the Private Endpoint connection.
  required final pulumi.Input<String> privateEndpointConnectionName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elasticSanName': elasticSanName,
      'privateEndpointConnectionName': privateEndpointConnectionName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elasticSanName: pulumi.decodeInput(
        map['elasticSanName'],
        pulumi.decodeString,
      ),
      privateEndpointConnectionName: pulumi.decodeInput(
        map['privateEndpointConnectionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

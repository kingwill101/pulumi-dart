// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appconfiguration_get_private_endpoint_connection_args_doc}
/// Arguments for getPrivateEndpointConnection.
/// {@endtemplate}
/// {@macro pulumi_appconfiguration_get_private_endpoint_connection_args_doc}
class const GetPrivateEndpointConnectionArgs({
  /// The name of the configuration store.
  required final pulumi.Input<String> configStoreName,

  /// Private endpoint connection name
  required final pulumi.Input<String> privateEndpointConnectionName,

  /// The name of the resource group to which the container registry belongs.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configStoreName': configStoreName,
      'privateEndpointConnectionName': privateEndpointConnectionName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configStoreName: pulumi.decodeInput(
        map['configStoreName'],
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

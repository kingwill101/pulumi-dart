// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_powerbi_get_private_endpoint_connection_args_doc}
/// Arguments for getPrivateEndpointConnection.
/// {@endtemplate}
/// {@macro pulumi_powerbi_get_private_endpoint_connection_args_doc}
class const GetPrivateEndpointConnectionArgs({
  /// The name of the Azure resource.
  required final pulumi.Input<String> azureResourceName,

  /// The name of the private endpoint.
  required final pulumi.Input<String> privateEndpointName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureResourceName': azureResourceName,
      'privateEndpointName': privateEndpointName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureResourceName: pulumi.decodeInput(
        map['azureResourceName'],
        pulumi.decodeString,
      ),
      privateEndpointName: pulumi.decodeInput(
        map['privateEndpointName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

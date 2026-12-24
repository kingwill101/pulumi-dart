// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_m365securityandcompliance_get_private_endpoint_connections_for_mippolicy_sync_args_doc}
/// Arguments for getPrivateEndpointConnectionsForMIPPolicySync.
/// {@endtemplate}
/// {@macro pulumi_m365securityandcompliance_get_private_endpoint_connections_for_mippolicy_sync_args_doc}
class const GetPrivateEndpointConnectionsForMIPPolicySyncArgs({
  /// The name of the private endpoint connection associated with the Azure resource
  required final pulumi.Input<String> privateEndpointConnectionName,

  /// The name of the resource group that contains the service instance.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the service instance.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateEndpointConnectionName': privateEndpointConnectionName,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateEndpointConnectionName: pulumi.decodeInput(
        map['privateEndpointConnectionName'],
        pulumi.decodeString,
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

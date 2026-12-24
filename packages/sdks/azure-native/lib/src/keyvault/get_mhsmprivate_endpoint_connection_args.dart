// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_keyvault_get_mhsmprivate_endpoint_connection_args_doc}
/// Arguments for getMHSMPrivateEndpointConnection.
/// {@endtemplate}
/// {@macro pulumi_keyvault_get_mhsmprivate_endpoint_connection_args_doc}
class const GetMHSMPrivateEndpointConnectionArgs({
  /// The name of the managed HSM Pool.
  required final pulumi.Input<String> name,

  /// Name of the private endpoint connection associated with the managed hsm pool.
  required final pulumi.Input<String> privateEndpointConnectionName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'privateEndpointConnectionName': privateEndpointConnectionName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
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

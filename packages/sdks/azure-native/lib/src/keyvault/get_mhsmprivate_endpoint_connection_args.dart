// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_keyvault_get_mhsmprivate_endpoint_connection_args_doc}
/// Arguments for getMHSMPrivateEndpointConnection.
/// {@endtemplate}
/// {@macro pulumi_keyvault_get_mhsmprivate_endpoint_connection_args_doc}
class GetMHSMPrivateEndpointConnectionArgs {
  /// The name of the managed HSM Pool.
  final pulumi.Input<String> name;
  /// Name of the private endpoint connection associated with the managed hsm pool.
  final pulumi.Input<String> privateEndpointConnectionName;
  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Creates a new [GetMHSMPrivateEndpointConnectionArgs].
  /// [name] The name of the managed HSM Pool.
  /// [privateEndpointConnectionName] Name of the private endpoint connection associated with the managed hsm pool.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  const GetMHSMPrivateEndpointConnectionArgs({
    required this.name,
    required this.privateEndpointConnectionName,
    required this.resourceGroupName,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'privateEndpointConnectionName': privateEndpointConnectionName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory GetMHSMPrivateEndpointConnectionArgs.fromMap(Map<String, dynamic> map) {
    return GetMHSMPrivateEndpointConnectionArgs(
      name: pulumi.Input.fromValue(map['name'] as String),
      privateEndpointConnectionName: pulumi.Input.fromValue(map['privateEndpointConnectionName'] as String),
      resourceGroupName: pulumi.Input.fromValue(map['resourceGroupName'] as String),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_private_endpoint.dart';

/// {@template pulumi_datafactory_managed_private_endpoint_args_doc}
/// The set of arguments for ManagedPrivateEndpoint.
/// {@endtemplate}
/// {@macro pulumi_datafactory_managed_private_endpoint_args_doc}
class const ManagedPrivateEndpointArgs({
  /// The factory name.
  required final pulumi.Input<String> factoryName,

  /// Managed private endpoint name
  final pulumi.Input<String?>? managedPrivateEndpointName,

  /// Managed virtual network name
  required final pulumi.Input<String> managedVirtualNetworkName,

  /// Managed private endpoint properties.
  required final pulumi.Input<ManagedPrivateEndpoint> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'factoryName': factoryName,
      'managedPrivateEndpointName': ?managedPrivateEndpointName,
      'managedVirtualNetworkName': managedVirtualNetworkName,
      'properties':
          pulumi.Input.mapInputValue<
            ManagedPrivateEndpoint,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      factoryName: pulumi.decodeInput(map['factoryName'], pulumi.decodeString),
      managedPrivateEndpointName: pulumi.decodeOptionalInput(
        map['managedPrivateEndpointName'],
        pulumi.decodeString,
      ),
      managedVirtualNetworkName: pulumi.decodeInput(
        map['managedVirtualNetworkName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        ManagedPrivateEndpoint.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

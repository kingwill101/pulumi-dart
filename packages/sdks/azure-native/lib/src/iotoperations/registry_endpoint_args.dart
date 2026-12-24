// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';
import 'registry_endpoint_properties.dart';

/// {@template pulumi_iotoperations_registry_endpoint_args_doc}
/// The set of arguments for RegistryEndpoint.
/// {@endtemplate}
/// {@macro pulumi_iotoperations_registry_endpoint_args_doc}
class const RegistryEndpointArgs({
  /// Edge location of the resource.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// Name of instance.
  required final pulumi.Input<String> instanceName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<RegistryEndpointProperties?>? properties,

  /// Name of RegistryEndpoint resource
  final pulumi.Input<String?>? registryEndpointName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'instanceName': instanceName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryEndpointProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'registryEndpointName': ?registryEndpointName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        RegistryEndpointProperties.fromMap,
      ),
      registryEndpointName: pulumi.decodeOptionalInput(
        map['registryEndpointName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

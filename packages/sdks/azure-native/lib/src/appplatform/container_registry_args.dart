// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_registry_properties.dart';

/// {@template pulumi_appplatform_container_registry_args_doc}
/// The set of arguments for ContainerRegistry.
/// {@endtemplate}
/// {@macro pulumi_appplatform_container_registry_args_doc}
class const ContainerRegistryArgs({
  /// The name of the container registry.
  final pulumi.Input<String?>? containerRegistryName,

  /// Properties of the container registry resource payload.
  final pulumi.Input<ContainerRegistryProperties?>? properties,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service resource.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerRegistryName': ?containerRegistryName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerRegistryProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerRegistryName: pulumi.decodeOptionalInput(
        map['containerRegistryName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ContainerRegistryProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}

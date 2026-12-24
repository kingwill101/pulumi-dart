// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'create_protection_container_mapping_input_properties.dart';

/// {@template pulumi_recoveryservices_replication_protection_container_mapping_args_doc}
/// The set of arguments for ReplicationProtectionContainerMapping.
/// {@endtemplate}
/// {@macro pulumi_recoveryservices_replication_protection_container_mapping_args_doc}
class const ReplicationProtectionContainerMappingArgs({
  /// Fabric name.
  required final pulumi.Input<String> fabricName,

  /// Protection container mapping name.
  final pulumi.Input<String?>? mappingName,

  /// Configure protection input properties.
  final pulumi.Input<CreateProtectionContainerMappingInputProperties?>?
  properties,

  /// Protection container name.
  required final pulumi.Input<String> protectionContainerName,

  /// The name of the resource group where the recovery services vault is present.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the recovery services vault.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricName': fabricName,
      'mappingName': ?mappingName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            CreateProtectionContainerMappingInputProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'protectionContainerName': protectionContainerName,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricName: pulumi.decodeInput(map['fabricName'], pulumi.decodeString),
      mappingName: pulumi.decodeOptionalInput(
        map['mappingName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        CreateProtectionContainerMappingInputProperties.fromMap,
      ),
      protectionContainerName: pulumi.decodeInput(
        map['protectionContainerName'],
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

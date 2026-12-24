// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_recoveryservices_get_replication_protection_container_mapping_args_doc}
/// Arguments for getReplicationProtectionContainerMapping.
/// {@endtemplate}
/// {@macro pulumi_recoveryservices_get_replication_protection_container_mapping_args_doc}
class const GetReplicationProtectionContainerMappingArgs({
  /// Fabric name.
  required final pulumi.Input<String> fabricName,

  /// Protection Container mapping name.
  required final pulumi.Input<String> mappingName,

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
      'mappingName': mappingName,
      'protectionContainerName': protectionContainerName,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricName: pulumi.decodeInput(map['fabricName'], pulumi.decodeString),
      mappingName: pulumi.decodeInput(map['mappingName'], pulumi.decodeString),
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

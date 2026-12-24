// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_recoveryservices_get_replication_storage_classification_mapping_args_doc}
/// Arguments for getReplicationStorageClassificationMapping.
/// {@endtemplate}
/// {@macro pulumi_recoveryservices_get_replication_storage_classification_mapping_args_doc}
class const GetReplicationStorageClassificationMappingArgs({
  /// Fabric name.
  required final pulumi.Input<String> fabricName,

  /// The name of the resource group where the recovery services vault is present.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the recovery services vault.
  required final pulumi.Input<String> resourceName,

  /// Storage classification mapping name.
  required final pulumi.Input<String> storageClassificationMappingName,

  /// Storage classification name.
  required final pulumi.Input<String> storageClassificationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricName': fabricName,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'storageClassificationMappingName': storageClassificationMappingName,
      'storageClassificationName': storageClassificationName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricName: pulumi.decodeInput(map['fabricName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      storageClassificationMappingName: pulumi.decodeInput(
        map['storageClassificationMappingName'],
        pulumi.decodeString,
      ),
      storageClassificationName: pulumi.decodeInput(
        map['storageClassificationName'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_mapping_input_properties.dart';

/// {@template pulumi_recoveryservices_replication_storage_classification_mapping_args_doc}
/// The set of arguments for ReplicationStorageClassificationMapping.
/// {@endtemplate}
/// {@macro pulumi_recoveryservices_replication_storage_classification_mapping_args_doc}
class const ReplicationStorageClassificationMappingArgs({
  /// Fabric name.
  required final pulumi.Input<String> fabricName,

  /// Storage mapping input properties.
  final pulumi.Input<StorageMappingInputProperties?>? properties,

  /// The name of the resource group where the recovery services vault is present.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the recovery services vault.
  required final pulumi.Input<String> resourceName,

  /// Storage classification mapping name.
  final pulumi.Input<String?>? storageClassificationMappingName,

  /// Storage classification name.
  required final pulumi.Input<String> storageClassificationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricName': fabricName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            StorageMappingInputProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'storageClassificationMappingName': ?storageClassificationMappingName,
      'storageClassificationName': storageClassificationName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricName: pulumi.decodeInput(map['fabricName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        StorageMappingInputProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      storageClassificationMappingName: pulumi.decodeOptionalInput(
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

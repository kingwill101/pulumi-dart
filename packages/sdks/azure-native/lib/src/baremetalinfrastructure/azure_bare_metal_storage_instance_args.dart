// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_bare_metal_storage_instance_identity.dart';
import 'storage_properties.dart';

/// {@template pulumi_baremetalinfrastructure_azure_bare_metal_storage_instance_args_doc}
/// The set of arguments for AzureBareMetalStorageInstance.
/// {@endtemplate}
/// {@macro pulumi_baremetalinfrastructure_azure_bare_metal_storage_instance_args_doc}
class const AzureBareMetalStorageInstanceArgs({
  /// Name of the Azure Bare Metal Storage Instance, also known as the ResourceName.
  final pulumi.Input<String?>? azureBareMetalStorageInstanceName,

  /// Specifies the AzureBareMetaStorageInstance unique ID.
  final pulumi.Input<String?>? azureBareMetalStorageInstanceUniqueIdentifier,

  /// The identity of Azure Bare Metal Storage Instance, if configured.
  final pulumi.Input<AzureBareMetalStorageInstanceIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the storage properties for the AzureBareMetalStorage instance.
  final pulumi.Input<StorageProperties?>? storageProperties,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBareMetalStorageInstanceName': ?azureBareMetalStorageInstanceName,
      'azureBareMetalStorageInstanceUniqueIdentifier':
          ?azureBareMetalStorageInstanceUniqueIdentifier,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            AzureBareMetalStorageInstanceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'storageProperties':
          ?pulumi.Input.mapOptionalInputValue<
            StorageProperties,
            Map<String, dynamic>
          >(storageProperties, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureBareMetalStorageInstanceName: pulumi.decodeOptionalInput(
        map['azureBareMetalStorageInstanceName'],
        pulumi.decodeString,
      ),
      azureBareMetalStorageInstanceUniqueIdentifier: pulumi.decodeOptionalInput(
        map['azureBareMetalStorageInstanceUniqueIdentifier'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        AzureBareMetalStorageInstanceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageProperties: pulumi.decodeOptionalObjectInput(
        map['storageProperties'],
        StorageProperties.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

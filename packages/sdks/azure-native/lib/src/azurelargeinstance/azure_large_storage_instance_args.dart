// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity.dart';
import 'storage_properties.dart';

/// {@template pulumi_azurelargeinstance_azure_large_storage_instance_args_doc}
/// The set of arguments for AzureLargeStorageInstance.
/// {@endtemplate}
/// {@macro pulumi_azurelargeinstance_azure_large_storage_instance_args_doc}
class const AzureLargeStorageInstanceArgs({
  /// Name of the AzureLargeStorageInstance.
  final pulumi.Input<String?>? azureLargeStorageInstanceName,

  /// Specifies the AzureLargeStorageInstance unique ID.
  final pulumi.Input<String?>? azureLargeStorageInstanceUniqueIdentifier,

  /// The managed service identities assigned to this resource.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the storage properties for the AzureLargeStorage instance.
  final pulumi.Input<StorageProperties?>? storageProperties,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureLargeStorageInstanceName': ?azureLargeStorageInstanceName,
      'azureLargeStorageInstanceUniqueIdentifier':
          ?azureLargeStorageInstanceUniqueIdentifier,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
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
      azureLargeStorageInstanceName: pulumi.decodeOptionalInput(
        map['azureLargeStorageInstanceName'],
        pulumi.decodeString,
      ),
      azureLargeStorageInstanceUniqueIdentifier: pulumi.decodeOptionalInput(
        map['azureLargeStorageInstanceUniqueIdentifier'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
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

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'copy_completion_error.dart';
import 'creation_data.dart';
import 'disk_purchase_plan.dart';
import 'disk_security_profile.dart';
import 'encryption.dart';
import 'encryption_settings_collection.dart';
import 'extended_location.dart';
import 'operating_system_types.dart';
import 'snapshot_sku.dart';
import 'supported_capabilities.dart';

/// {@template pulumi_compute_snapshot_args_doc}
/// The set of arguments for Snapshot.
/// {@endtemplate}
/// {@macro pulumi_compute_snapshot_args_doc}
class const SnapshotArgs({
  /// Percentage complete for the background copy when a resource is created via the CopyStart operation.
  final pulumi.Input<double?>? completionPercent,

  /// Indicates the error details if the background copy of a resource created via the CopyStart operation fails.
  final pulumi.Input<CopyCompletionError?>? copyCompletionError,

  /// Disk source information. CreationData information cannot be changed after the disk has been created.
  required final pulumi.Input<CreationData> creationData,

  /// Additional authentication requirements when exporting or uploading to a disk or snapshot.
  final pulumi.Input<dynamic>? dataAccessAuthMode,

  /// ARM id of the DiskAccess resource for using private endpoints on disks.
  final pulumi.Input<String?>? diskAccessId,

  /// If creationData.createOption is Empty, this field is mandatory and it indicates the size of the disk to create. If this field is present for updates or creation with other options, it indicates a resize. Resizes are only allowed if the disk is not attached to a running VM, and can only increase the disk's size.
  final pulumi.Input<int?>? diskSizeGB,

  /// Encryption property can be used to encrypt data at rest with customer managed keys or platform managed keys.
  final pulumi.Input<Encryption?>? encryption,

  /// Encryption settings collection used be Azure Disk Encryption, can contain multiple encryption settings per disk or snapshot.
  final pulumi.Input<EncryptionSettingsCollection?>?
  encryptionSettingsCollection,

  /// The extended location where the snapshot will be created. Extended location cannot be changed.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// The hypervisor generation of the Virtual Machine. Applicable to OS disks only.
  final pulumi.Input<dynamic>? hyperVGeneration,

  /// Whether a snapshot is incremental. Incremental snapshots on the same disk occupy less space than full snapshots and can be diffed.
  final pulumi.Input<bool?>? incremental,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Policy for accessing the disk via network.
  final pulumi.Input<dynamic>? networkAccessPolicy,

  /// The Operating System type.
  final pulumi.Input<OperatingSystemTypes?>? osType,

  /// Policy for controlling export on the disk.
  final pulumi.Input<dynamic>? publicNetworkAccess,

  /// Purchase plan information for the image from which the source disk for the snapshot was originally created.
  final pulumi.Input<DiskPurchasePlan?>? purchasePlan,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Contains the security related information for the resource.
  final pulumi.Input<DiskSecurityProfile?>? securityProfile,

  /// The snapshots sku name. Can be Standard_LRS, Premium_LRS, or Standard_ZRS. This is an optional parameter for incremental snapshot and the default behavior is the SKU will be set to the same sku as the previous snapshot
  final pulumi.Input<SnapshotSku?>? sku,

  /// The name of the snapshot that is being created. The name can't be changed after the snapshot is created. Supported characters for the name are a-z, A-Z, 0-9, _ and -. The max name length is 80 characters.
  final pulumi.Input<String?>? snapshotName,

  /// List of supported capabilities for the image from which the source disk from the snapshot was originally created.
  final pulumi.Input<SupportedCapabilities?>? supportedCapabilities,

  /// Indicates the OS on a snapshot supports hibernation.
  final pulumi.Input<bool?>? supportsHibernation,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completionPercent': ?completionPercent,
      'copyCompletionError':
          ?pulumi.Input.mapOptionalInputValue<
            CopyCompletionError,
            Map<String, dynamic>
          >(copyCompletionError, (value) => value.toMap()),
      'creationData':
          pulumi.Input.mapInputValue<CreationData, Map<String, dynamic>>(
            creationData,
            (value) => value.toMap(),
          ),
      'dataAccessAuthMode': ?dataAccessAuthMode,
      'diskAccessId': ?diskAccessId,
      'diskSizeGB': ?diskSizeGB,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<Encryption, Map<String, dynamic>>(
            encryption,
            (value) => value.toMap(),
          ),
      'encryptionSettingsCollection':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionSettingsCollection,
            Map<String, dynamic>
          >(encryptionSettingsCollection, (value) => value.toMap()),
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'hyperVGeneration': ?hyperVGeneration,
      'incremental': ?incremental,
      'location': ?location,
      'networkAccessPolicy': ?networkAccessPolicy,
      'osType':
          ?pulumi.Input.mapOptionalInputValue<OperatingSystemTypes, String>(
            osType,
            (value) => value.wireValue,
          ),
      'publicNetworkAccess': ?publicNetworkAccess,
      'purchasePlan':
          ?pulumi.Input.mapOptionalInputValue<
            DiskPurchasePlan,
            Map<String, dynamic>
          >(purchasePlan, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'securityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            DiskSecurityProfile,
            Map<String, dynamic>
          >(securityProfile, (value) => value.toMap()),
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            SnapshotSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'snapshotName': ?snapshotName,
      'supportedCapabilities':
          ?pulumi.Input.mapOptionalInputValue<
            SupportedCapabilities,
            Map<String, dynamic>
          >(supportedCapabilities, (value) => value.toMap()),
      'supportsHibernation': ?supportsHibernation,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completionPercent: pulumi.decodeOptionalInput(
        map['completionPercent'],
        pulumi.decodeNumber,
      ),
      copyCompletionError: pulumi.decodeOptionalObjectInput(
        map['copyCompletionError'],
        CopyCompletionError.fromMap,
      ),
      creationData: pulumi.decodeObjectInput(
        map['creationData'],
        CreationData.fromMap,
      ),
      dataAccessAuthMode: pulumi.decodeOptionalInput(
        map['dataAccessAuthMode'],
        (value) => value,
      ),
      diskAccessId: pulumi.decodeOptionalInput(
        map['diskAccessId'],
        pulumi.decodeString,
      ),
      diskSizeGB: pulumi.decodeOptionalInput(
        map['diskSizeGB'],
        pulumi.decodeInt,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        Encryption.fromMap,
      ),
      encryptionSettingsCollection: pulumi.decodeOptionalObjectInput(
        map['encryptionSettingsCollection'],
        EncryptionSettingsCollection.fromMap,
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      hyperVGeneration: pulumi.decodeOptionalInput(
        map['hyperVGeneration'],
        (value) => value,
      ),
      incremental: pulumi.decodeOptionalInput(
        map['incremental'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkAccessPolicy: pulumi.decodeOptionalInput(
        map['networkAccessPolicy'],
        (value) => value,
      ),
      osType: pulumi.decodeEnumOptionalInput(
        map['osType'],
        OperatingSystemTypes.fromValue,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      purchasePlan: pulumi.decodeOptionalObjectInput(
        map['purchasePlan'],
        DiskPurchasePlan.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securityProfile: pulumi.decodeOptionalObjectInput(
        map['securityProfile'],
        DiskSecurityProfile.fromMap,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], SnapshotSku.fromMap),
      snapshotName: pulumi.decodeOptionalInput(
        map['snapshotName'],
        pulumi.decodeString,
      ),
      supportedCapabilities: pulumi.decodeOptionalObjectInput(
        map['supportedCapabilities'],
        SupportedCapabilities.fromMap,
      ),
      supportsHibernation: pulumi.decodeOptionalInput(
        map['supportsHibernation'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

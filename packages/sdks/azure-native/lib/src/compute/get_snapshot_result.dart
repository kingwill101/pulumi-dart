// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'copy_completion_error_response.dart';
import 'creation_data_response.dart';
import 'disk_purchase_plan_response.dart';
import 'disk_security_profile_response.dart';
import 'encryption_response.dart';
import 'encryption_settings_collection_response.dart';
import 'extended_location_response.dart';
import 'snapshot_sku_response.dart';
import 'supported_capabilities_response.dart';
import 'system_data_response.dart';

/// Result data returned by getSnapshot.
class const GetSnapshotResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Percentage complete for the background copy when a resource is created via the CopyStart operation.
  final double? completionPercent,

  /// Indicates the error details if the background copy of a resource created via the CopyStart operation fails.
  final CopyCompletionErrorResponse? copyCompletionError,

  /// Disk source information. CreationData information cannot be changed after the disk has been created.
  final CreationDataResponse? creationData,

  /// Additional authentication requirements when exporting or uploading to a disk or snapshot.
  final String? dataAccessAuthMode,

  /// ARM id of the DiskAccess resource for using private endpoints on disks.
  final String? diskAccessId,

  /// The size of the disk in bytes. This field is read only.
  final double? diskSizeBytes,

  /// If creationData.createOption is Empty, this field is mandatory and it indicates the size of the disk to create. If this field is present for updates or creation with other options, it indicates a resize. Resizes are only allowed if the disk is not attached to a running VM, and can only increase the disk's size.
  final int? diskSizeGB,

  /// The state of the snapshot.
  final String? diskState,

  /// Encryption property can be used to encrypt data at rest with customer managed keys or platform managed keys.
  final EncryptionResponse? encryption,

  /// Encryption settings collection used be Azure Disk Encryption, can contain multiple encryption settings per disk or snapshot.
  final EncryptionSettingsCollectionResponse? encryptionSettingsCollection,

  /// The extended location where the snapshot will be created. Extended location cannot be changed.
  final ExtendedLocationResponse? extendedLocation,

  /// The hypervisor generation of the Virtual Machine. Applicable to OS disks only.
  final String? hyperVGeneration,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Whether a snapshot is incremental. Incremental snapshots on the same disk occupy less space than full snapshots and can be diffed.
  final bool? incremental,

  /// Incremental snapshots for a disk share an incremental snapshot family id. The Get Page Range Diff API can only be called on incremental snapshots with the same family id.
  final String? incrementalSnapshotFamilyId,

  /// The geo-location where the resource lives
  final String? location,

  /// Unused. Always Null.
  final String? managedBy,

  /// The name of the resource
  final String? name,

  /// Policy for accessing the disk via network.
  final String? networkAccessPolicy,

  /// The Operating System type.
  final String? osType,

  /// The disk provisioning state.
  final String? provisioningState,

  /// Policy for controlling export on the disk.
  final String? publicNetworkAccess,

  /// Purchase plan information for the image from which the source disk for the snapshot was originally created.
  final DiskPurchasePlanResponse? purchasePlan,

  /// Contains the security related information for the resource.
  final DiskSecurityProfileResponse? securityProfile,

  /// The snapshots sku name. Can be Standard_LRS, Premium_LRS, or Standard_ZRS. This is an optional parameter for incremental snapshot and the default behavior is the SKU will be set to the same sku as the previous snapshot
  final SnapshotSkuResponse? sku,

  /// List of supported capabilities for the image from which the source disk from the snapshot was originally created.
  final SupportedCapabilitiesResponse? supportedCapabilities,

  /// Indicates the OS on a snapshot supports hibernation.
  final bool? supportsHibernation,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The time when the snapshot was created.
  final String? timeCreated,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Unique Guid identifying the resource.
  final String? uniqueId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'completionPercent': ?completionPercent,
      'copyCompletionError': ?copyCompletionError?.toMap(),
      'creationData': ?creationData?.toMap(),
      'dataAccessAuthMode': ?dataAccessAuthMode,
      'diskAccessId': ?diskAccessId,
      'diskSizeBytes': ?diskSizeBytes,
      'diskSizeGB': ?diskSizeGB,
      'diskState': ?diskState,
      'encryption': ?encryption?.toMap(),
      'encryptionSettingsCollection': ?encryptionSettingsCollection?.toMap(),
      'extendedLocation': ?extendedLocation?.toMap(),
      'hyperVGeneration': ?hyperVGeneration,
      'id': ?id,
      'incremental': ?incremental,
      'incrementalSnapshotFamilyId': ?incrementalSnapshotFamilyId,
      'location': ?location,
      'managedBy': ?managedBy,
      'name': ?name,
      'networkAccessPolicy': ?networkAccessPolicy,
      'osType': ?osType,
      'provisioningState': ?provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'purchasePlan': ?purchasePlan?.toMap(),
      'securityProfile': ?securityProfile?.toMap(),
      'sku': ?sku?.toMap(),
      'supportedCapabilities': ?supportedCapabilities?.toMap(),
      'supportsHibernation': ?supportsHibernation,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'timeCreated': ?timeCreated,
      'type': ?type,
      'uniqueId': ?uniqueId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      completionPercent: pulumi.decodeOptional(
        map['completionPercent'],
        pulumi.decodeNumber,
      ),
      copyCompletionError: pulumi.decodeNullableObject(
        map['copyCompletionError'],
        CopyCompletionErrorResponse.fromMap,
      ),
      creationData: pulumi.decodeNullableObject(
        map['creationData'],
        CreationDataResponse.fromMap,
      ),
      dataAccessAuthMode: pulumi.decodeOptional(
        map['dataAccessAuthMode'],
        pulumi.decodeString,
      ),
      diskAccessId: pulumi.decodeOptional(
        map['diskAccessId'],
        pulumi.decodeString,
      ),
      diskSizeBytes: pulumi.decodeOptional(
        map['diskSizeBytes'],
        pulumi.decodeNumber,
      ),
      diskSizeGB: pulumi.decodeOptional(map['diskSizeGB'], pulumi.decodeInt),
      diskState: pulumi.decodeOptional(map['diskState'], pulumi.decodeString),
      encryption: pulumi.decodeNullableObject(
        map['encryption'],
        EncryptionResponse.fromMap,
      ),
      encryptionSettingsCollection: pulumi.decodeNullableObject(
        map['encryptionSettingsCollection'],
        EncryptionSettingsCollectionResponse.fromMap,
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      hyperVGeneration: pulumi.decodeOptional(
        map['hyperVGeneration'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      incremental: pulumi.decodeOptional(map['incremental'], pulumi.decodeBool),
      incrementalSnapshotFamilyId: pulumi.decodeOptional(
        map['incrementalSnapshotFamilyId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedBy: pulumi.decodeOptional(map['managedBy'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkAccessPolicy: pulumi.decodeOptional(
        map['networkAccessPolicy'],
        pulumi.decodeString,
      ),
      osType: pulumi.decodeOptional(map['osType'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      purchasePlan: pulumi.decodeNullableObject(
        map['purchasePlan'],
        DiskPurchasePlanResponse.fromMap,
      ),
      securityProfile: pulumi.decodeNullableObject(
        map['securityProfile'],
        DiskSecurityProfileResponse.fromMap,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SnapshotSkuResponse.fromMap),
      supportedCapabilities: pulumi.decodeNullableObject(
        map['supportedCapabilities'],
        SupportedCapabilitiesResponse.fromMap,
      ),
      supportsHibernation: pulumi.decodeOptional(
        map['supportsHibernation'],
        pulumi.decodeBool,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeCreated: pulumi.decodeOptional(
        map['timeCreated'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uniqueId: pulumi.decodeOptional(map['uniqueId'], pulumi.decodeString),
    );
  }
}

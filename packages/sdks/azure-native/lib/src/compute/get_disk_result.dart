// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'creation_data_response.dart';
import 'disk_purchase_plan_response.dart';
import 'disk_security_profile_response.dart';
import 'disk_sku_response.dart';
import 'encryption_response.dart';
import 'encryption_settings_collection_response.dart';
import 'extended_location_response.dart';
import 'property_updates_in_progress_response.dart';
import 'share_info_element_response.dart';
import 'supported_capabilities_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDisk.
class const GetDiskResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Set to true to enable bursting beyond the provisioned performance target of the disk. Bursting is disabled by default. Does not apply to Ultra disks.
  final bool? burstingEnabled,

  /// Latest time when bursting was last enabled on a disk.
  final String? burstingEnabledTime,

  /// Percentage complete for the background copy when a resource is created via the CopyStart operation.
  final double? completionPercent,

  /// Disk source information. CreationData information cannot be changed after the disk has been created.
  final CreationDataResponse? creationData,

  /// Additional authentication requirements when exporting or uploading to a disk or snapshot.
  final String? dataAccessAuthMode,

  /// ARM id of the DiskAccess resource for using private endpoints on disks.
  final String? diskAccessId,

  /// The total number of IOPS that will be allowed across all VMs mounting the shared disk as ReadOnly. One operation can transfer between 4k and 256k bytes.
  final double? diskIOPSReadOnly,

  /// The number of IOPS allowed for this disk; only settable for UltraSSD disks. One operation can transfer between 4k and 256k bytes.
  final double? diskIOPSReadWrite,

  /// The total throughput (MBps) that will be allowed across all VMs mounting the shared disk as ReadOnly. MBps means millions of bytes per second - MB here uses the ISO notation, of powers of 10.
  final double? diskMBpsReadOnly,

  /// The bandwidth allowed for this disk; only settable for UltraSSD disks. MBps means millions of bytes per second - MB here uses the ISO notation, of powers of 10.
  final double? diskMBpsReadWrite,

  /// The size of the disk in bytes. This field is read only.
  final double? diskSizeBytes,

  /// If creationData.createOption is Empty, this field is mandatory and it indicates the size of the disk to create. If this field is present for updates or creation with other options, it indicates a resize. Resizes are only allowed if the disk is not attached to a running VM, and can only increase the disk's size.
  final int? diskSizeGB,

  /// The state of the disk.
  final String? diskState,

  /// Encryption property can be used to encrypt data at rest with customer managed keys or platform managed keys.
  final EncryptionResponse? encryption,

  /// Encryption settings collection used for Azure Disk Encryption, can contain multiple encryption settings per disk or snapshot.
  final EncryptionSettingsCollectionResponse? encryptionSettingsCollection,

  /// The extended location where the disk will be created. Extended location cannot be changed.
  final ExtendedLocationResponse? extendedLocation,

  /// The hypervisor generation of the Virtual Machine. Applicable to OS disks only.
  final String? hyperVGeneration,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The UTC time when the ownership state of the disk was last changed i.e., the time the disk was last attached or detached from a VM or the time when the VM to which the disk was attached was deallocated or started.
  final String? lastOwnershipUpdateTime,

  /// The geo-location where the resource lives
  final String? location,

  /// A relative URI containing the ID of the VM that has the disk attached.
  final String? managedBy,

  /// List of relative URIs containing the IDs of the VMs that have the disk attached. maxShares should be set to a value greater than one for disks to allow attaching them to multiple VMs.
  final List<String>? managedByExtended,

  /// The maximum number of VMs that can attach to the disk at the same time. Value greater than one indicates a disk that can be mounted on multiple VMs at the same time.
  final int? maxShares,

  /// The name of the resource
  final String? name,

  /// Policy for accessing the disk via network.
  final String? networkAccessPolicy,

  /// Setting this property to true improves reliability and performance of data disks that are frequently (more than 5 times a day) by detached from one virtual machine and attached to another. This property should not be set for disks that are not detached and attached frequently as it causes the disks to not align with the fault domain of the virtual machine.
  final bool? optimizedForFrequentAttach,

  /// The Operating System type.
  final String? osType,

  /// Properties of the disk for which update is pending.
  final PropertyUpdatesInProgressResponse? propertyUpdatesInProgress,

  /// The disk provisioning state.
  final String? provisioningState,

  /// Policy for controlling export on the disk.
  final String? publicNetworkAccess,

  /// Purchase plan information for the the image from which the OS disk was created. E.g. - {name: 2019-Datacenter, publisher: MicrosoftWindowsServer, product: WindowsServer}
  final DiskPurchasePlanResponse? purchasePlan,

  /// Contains the security related information for the resource.
  final DiskSecurityProfileResponse? securityProfile,

  /// Details of the list of all VMs that have the disk attached. maxShares should be set to a value greater than one for disks to allow attaching them to multiple VMs.
  final List<ShareInfoElementResponse>? shareInfo,

  /// The disks sku name. Can be Standard_LRS, Premium_LRS, StandardSSD_LRS, UltraSSD_LRS, Premium_ZRS, StandardSSD_ZRS, or PremiumV2_LRS.
  final DiskSkuResponse? sku,

  /// List of supported capabilities for the image from which the OS disk was created.
  final SupportedCapabilitiesResponse? supportedCapabilities,

  /// Indicates the OS on a disk supports hibernation.
  final bool? supportsHibernation,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Performance tier of the disk (e.g, P4, S10) as described here: https://azure.microsoft.com/en-us/pricing/details/managed-disks/. Does not apply to Ultra disks.
  final String? tier,

  /// The time when the disk was created.
  final String? timeCreated,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Unique Guid identifying the resource.
  final String? uniqueId,

  /// The Logical zone list for Disk.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'burstingEnabled': ?burstingEnabled,
      'burstingEnabledTime': ?burstingEnabledTime,
      'completionPercent': ?completionPercent,
      'creationData': ?creationData?.toMap(),
      'dataAccessAuthMode': ?dataAccessAuthMode,
      'diskAccessId': ?diskAccessId,
      'diskIOPSReadOnly': ?diskIOPSReadOnly,
      'diskIOPSReadWrite': ?diskIOPSReadWrite,
      'diskMBpsReadOnly': ?diskMBpsReadOnly,
      'diskMBpsReadWrite': ?diskMBpsReadWrite,
      'diskSizeBytes': ?diskSizeBytes,
      'diskSizeGB': ?diskSizeGB,
      'diskState': ?diskState,
      'encryption': ?encryption?.toMap(),
      'encryptionSettingsCollection': ?encryptionSettingsCollection?.toMap(),
      'extendedLocation': ?extendedLocation?.toMap(),
      'hyperVGeneration': ?hyperVGeneration,
      'id': ?id,
      'lastOwnershipUpdateTime': ?lastOwnershipUpdateTime,
      'location': ?location,
      'managedBy': ?managedBy,
      'managedByExtended': ?managedByExtended,
      'maxShares': ?maxShares,
      'name': ?name,
      'networkAccessPolicy': ?networkAccessPolicy,
      'optimizedForFrequentAttach': ?optimizedForFrequentAttach,
      'osType': ?osType,
      'propertyUpdatesInProgress': ?propertyUpdatesInProgress?.toMap(),
      'provisioningState': ?provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'purchasePlan': ?purchasePlan?.toMap(),
      'securityProfile': ?securityProfile?.toMap(),
      'shareInfo': ?switch (shareInfo) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ShareInfoElementResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sku': ?sku?.toMap(),
      'supportedCapabilities': ?supportedCapabilities?.toMap(),
      'supportsHibernation': ?supportsHibernation,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'tier': ?tier,
      'timeCreated': ?timeCreated,
      'type': ?type,
      'uniqueId': ?uniqueId,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      burstingEnabled: pulumi.decodeOptional(
        map['burstingEnabled'],
        pulumi.decodeBool,
      ),
      burstingEnabledTime: pulumi.decodeOptional(
        map['burstingEnabledTime'],
        pulumi.decodeString,
      ),
      completionPercent: pulumi.decodeOptional(
        map['completionPercent'],
        pulumi.decodeNumber,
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
      diskIOPSReadOnly: pulumi.decodeOptional(
        map['diskIOPSReadOnly'],
        pulumi.decodeNumber,
      ),
      diskIOPSReadWrite: pulumi.decodeOptional(
        map['diskIOPSReadWrite'],
        pulumi.decodeNumber,
      ),
      diskMBpsReadOnly: pulumi.decodeOptional(
        map['diskMBpsReadOnly'],
        pulumi.decodeNumber,
      ),
      diskMBpsReadWrite: pulumi.decodeOptional(
        map['diskMBpsReadWrite'],
        pulumi.decodeNumber,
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
      lastOwnershipUpdateTime: pulumi.decodeOptional(
        map['lastOwnershipUpdateTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedBy: pulumi.decodeOptional(map['managedBy'], pulumi.decodeString),
      managedByExtended: pulumi.decodeOptional(
        map['managedByExtended'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxShares: pulumi.decodeOptional(map['maxShares'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkAccessPolicy: pulumi.decodeOptional(
        map['networkAccessPolicy'],
        pulumi.decodeString,
      ),
      optimizedForFrequentAttach: pulumi.decodeOptional(
        map['optimizedForFrequentAttach'],
        pulumi.decodeBool,
      ),
      osType: pulumi.decodeOptional(map['osType'], pulumi.decodeString),
      propertyUpdatesInProgress: pulumi.decodeNullableObject(
        map['propertyUpdatesInProgress'],
        PropertyUpdatesInProgressResponse.fromMap,
      ),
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
      shareInfo: pulumi.decodeOptional(
        map['shareInfo'],
        (value) =>
            pulumi.decodeObjectList(value, ShareInfoElementResponse.fromMap),
      ),
      sku: pulumi.decodeNullableObject(map['sku'], DiskSkuResponse.fromMap),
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
      tier: pulumi.decodeOptional(map['tier'], pulumi.decodeString),
      timeCreated: pulumi.decodeOptional(
        map['timeCreated'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uniqueId: pulumi.decodeOptional(map['uniqueId'], pulumi.decodeString),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

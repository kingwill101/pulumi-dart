// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'creation_data.dart';
import 'disk_purchase_plan.dart';
import 'disk_security_profile.dart';
import 'disk_sku.dart';
import 'encryption.dart';
import 'encryption_settings_collection.dart';
import 'extended_location.dart';
import 'operating_system_types.dart';
import 'supported_capabilities.dart';

/// {@template pulumi_compute_disk_args_doc}
/// The set of arguments for Disk.
/// {@endtemplate}
/// {@macro pulumi_compute_disk_args_doc}
class const DiskArgs({
  /// Set to true to enable bursting beyond the provisioned performance target of the disk. Bursting is disabled by default. Does not apply to Ultra disks.
  final pulumi.Input<bool?>? burstingEnabled,

  /// Percentage complete for the background copy when a resource is created via the CopyStart operation.
  final pulumi.Input<double?>? completionPercent,

  /// Disk source information. CreationData information cannot be changed after the disk has been created.
  required final pulumi.Input<CreationData> creationData,

  /// Additional authentication requirements when exporting or uploading to a disk or snapshot.
  final pulumi.Input<dynamic>? dataAccessAuthMode,

  /// ARM id of the DiskAccess resource for using private endpoints on disks.
  final pulumi.Input<String?>? diskAccessId,

  /// The total number of IOPS that will be allowed across all VMs mounting the shared disk as ReadOnly. One operation can transfer between 4k and 256k bytes.
  final pulumi.Input<double?>? diskIOPSReadOnly,

  /// The number of IOPS allowed for this disk; only settable for UltraSSD disks. One operation can transfer between 4k and 256k bytes.
  final pulumi.Input<double?>? diskIOPSReadWrite,

  /// The total throughput (MBps) that will be allowed across all VMs mounting the shared disk as ReadOnly. MBps means millions of bytes per second - MB here uses the ISO notation, of powers of 10.
  final pulumi.Input<double?>? diskMBpsReadOnly,

  /// The bandwidth allowed for this disk; only settable for UltraSSD disks. MBps means millions of bytes per second - MB here uses the ISO notation, of powers of 10.
  final pulumi.Input<double?>? diskMBpsReadWrite,

  /// The name of the managed disk that is being created. The name can't be changed after the disk is created. Supported characters for the name are a-z, A-Z, 0-9, _ and -. The maximum name length is 80 characters.
  final pulumi.Input<String?>? diskName,

  /// If creationData.createOption is Empty, this field is mandatory and it indicates the size of the disk to create. If this field is present for updates or creation with other options, it indicates a resize. Resizes are only allowed if the disk is not attached to a running VM, and can only increase the disk's size.
  final pulumi.Input<int?>? diskSizeGB,

  /// Encryption property can be used to encrypt data at rest with customer managed keys or platform managed keys.
  final pulumi.Input<Encryption?>? encryption,

  /// Encryption settings collection used for Azure Disk Encryption, can contain multiple encryption settings per disk or snapshot.
  final pulumi.Input<EncryptionSettingsCollection?>?
  encryptionSettingsCollection,

  /// The extended location where the disk will be created. Extended location cannot be changed.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// The hypervisor generation of the Virtual Machine. Applicable to OS disks only.
  final pulumi.Input<dynamic>? hyperVGeneration,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The maximum number of VMs that can attach to the disk at the same time. Value greater than one indicates a disk that can be mounted on multiple VMs at the same time.
  final pulumi.Input<int?>? maxShares,

  /// Policy for accessing the disk via network.
  final pulumi.Input<dynamic>? networkAccessPolicy,

  /// Setting this property to true improves reliability and performance of data disks that are frequently (more than 5 times a day) by detached from one virtual machine and attached to another. This property should not be set for disks that are not detached and attached frequently as it causes the disks to not align with the fault domain of the virtual machine.
  final pulumi.Input<bool?>? optimizedForFrequentAttach,

  /// The Operating System type.
  final pulumi.Input<OperatingSystemTypes?>? osType,

  /// Policy for controlling export on the disk.
  final pulumi.Input<dynamic>? publicNetworkAccess,

  /// Purchase plan information for the the image from which the OS disk was created. E.g. - {name: 2019-Datacenter, publisher: MicrosoftWindowsServer, product: WindowsServer}
  final pulumi.Input<DiskPurchasePlan?>? purchasePlan,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Contains the security related information for the resource.
  final pulumi.Input<DiskSecurityProfile?>? securityProfile,

  /// The disks sku name. Can be Standard_LRS, Premium_LRS, StandardSSD_LRS, UltraSSD_LRS, Premium_ZRS, StandardSSD_ZRS, or PremiumV2_LRS.
  final pulumi.Input<DiskSku?>? sku,

  /// List of supported capabilities for the image from which the OS disk was created.
  final pulumi.Input<SupportedCapabilities?>? supportedCapabilities,

  /// Indicates the OS on a disk supports hibernation.
  final pulumi.Input<bool?>? supportsHibernation,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Performance tier of the disk (e.g, P4, S10) as described here: https://azure.microsoft.com/en-us/pricing/details/managed-disks/. Does not apply to Ultra disks.
  final pulumi.Input<String?>? tier,

  /// The Logical zone list for Disk.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'burstingEnabled': ?burstingEnabled,
      'completionPercent': ?completionPercent,
      'creationData':
          pulumi.Input.mapInputValue<CreationData, Map<String, dynamic>>(
            creationData,
            (value) => value.toMap(),
          ),
      'dataAccessAuthMode': ?dataAccessAuthMode,
      'diskAccessId': ?diskAccessId,
      'diskIOPSReadOnly': ?diskIOPSReadOnly,
      'diskIOPSReadWrite': ?diskIOPSReadWrite,
      'diskMBpsReadOnly': ?diskMBpsReadOnly,
      'diskMBpsReadWrite': ?diskMBpsReadWrite,
      'diskName': ?diskName,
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
      'location': ?location,
      'maxShares': ?maxShares,
      'networkAccessPolicy': ?networkAccessPolicy,
      'optimizedForFrequentAttach': ?optimizedForFrequentAttach,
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
      'sku': ?pulumi.Input.mapOptionalInputValue<DiskSku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'supportedCapabilities':
          ?pulumi.Input.mapOptionalInputValue<
            SupportedCapabilities,
            Map<String, dynamic>
          >(supportedCapabilities, (value) => value.toMap()),
      'supportsHibernation': ?supportsHibernation,
      'tags': ?tags,
      'tier': ?tier,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      burstingEnabled: pulumi.decodeOptionalInput(
        map['burstingEnabled'],
        pulumi.decodeBool,
      ),
      completionPercent: pulumi.decodeOptionalInput(
        map['completionPercent'],
        pulumi.decodeNumber,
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
      diskIOPSReadOnly: pulumi.decodeOptionalInput(
        map['diskIOPSReadOnly'],
        pulumi.decodeNumber,
      ),
      diskIOPSReadWrite: pulumi.decodeOptionalInput(
        map['diskIOPSReadWrite'],
        pulumi.decodeNumber,
      ),
      diskMBpsReadOnly: pulumi.decodeOptionalInput(
        map['diskMBpsReadOnly'],
        pulumi.decodeNumber,
      ),
      diskMBpsReadWrite: pulumi.decodeOptionalInput(
        map['diskMBpsReadWrite'],
        pulumi.decodeNumber,
      ),
      diskName: pulumi.decodeOptionalInput(
        map['diskName'],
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
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maxShares: pulumi.decodeOptionalInput(map['maxShares'], pulumi.decodeInt),
      networkAccessPolicy: pulumi.decodeOptionalInput(
        map['networkAccessPolicy'],
        (value) => value,
      ),
      optimizedForFrequentAttach: pulumi.decodeOptionalInput(
        map['optimizedForFrequentAttach'],
        pulumi.decodeBool,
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
      sku: pulumi.decodeOptionalObjectInput(map['sku'], DiskSku.fromMap),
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
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

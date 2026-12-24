// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_disk_encryption_settings.dart';

/// {@template pulumi_compute_managed_disk_managed_disk_args_doc}
/// The set of arguments for ManagedDisk.
/// {@endtemplate}
/// {@macro pulumi_compute_managed_disk_managed_disk_args_doc}
class const ManagedDiskArgs({
  /// The method to use when creating the managed disk. Changing this forces a new resource to be created. Possible values include:
  /// * `Import` - Import a VHD file in to the managed disk (VHD specified with `sourceUri`).
  /// * `ImportSecure` - Securely import a VHD file in to the managed disk (VHD specified with `sourceUri`).
  /// * `Empty` - Create an empty managed disk.
  /// * `Copy` - Copy an existing managed disk or snapshot (specified with `sourceResourceId`).
  /// * `FromImage` - Copy a Platform Image (specified with `imageReferenceId`)
  /// * `Restore` - Set by Azure Backup or Site Recovery on a restored disk (specified with `sourceResourceId`).
  /// * `Upload` - Upload a VHD disk with the help of SAS URL (to be used with `uploadSizeBytes`).
  required final pulumi.Input<String> createOption,

  /// The ID of the disk access resource for using private endpoints on disks.
  ///
  /// &gt; **Note:** `diskAccessId` is only supported when `networkAccessPolicy` is set to `AllowPrivate`.
  final pulumi.Input<String?>? diskAccessId,

  /// The ID of a Disk Encryption Set which should be used to encrypt this Managed Disk. Conflicts with `secureVmDiskEncryptionSetId`.
  ///
  /// &gt; **NOTE:** The Disk Encryption Set must have the `Reader` Role Assignment scoped on the Key Vault - in addition to an Access Policy to the Key Vault
  ///
  /// &gt; **NOTE:** Disk Encryption Sets are in Public Preview in a limited set of regions
  final pulumi.Input<String?>? diskEncryptionSetId,

  /// The number of IOPS allowed across all VMs mounting the shared disk as read-only; only settable for UltraSSD disks and PremiumV2 disks with shared disk enabled. One operation can transfer between 4k and 256k bytes.
  final pulumi.Input<int?>? diskIopsReadOnly,

  /// The number of IOPS allowed for this disk; only settable for UltraSSD disks and PremiumV2 disks. One operation can transfer between 4k and 256k bytes.
  final pulumi.Input<int?>? diskIopsReadWrite,

  /// The bandwidth allowed across all VMs mounting the shared disk as read-only; only settable for UltraSSD disks and PremiumV2 disks with shared disk enabled. MBps means millions of bytes per second.
  final pulumi.Input<int?>? diskMbpsReadOnly,

  /// The bandwidth allowed for this disk; only settable for UltraSSD disks and PremiumV2 disks. MBps means millions of bytes per second.
  final pulumi.Input<int?>? diskMbpsReadWrite,

  /// (Optional, Required for a new managed disk) Specifies the size of the managed disk to create in gigabytes. If `createOption` is `Copy` or `FromImage`, then the value must be equal to or greater than the source's size. The size can only be increased.
  ///
  /// &gt; **NOTE:** In certain conditions the Data Disk size can be updated without shutting down the Virtual Machine, however only a subset of Virtual Machine SKUs/Disk combinations support this. More information can be found [for Linux Virtual Machines](https://learn.microsoft.com/en-us/azure/virtual-machines/linux/expand-disks?tabs=azure-cli%2Cubuntu#expand-without-downtime) and [Windows Virtual Machines](https://learn.microsoft.com/azure/virtual-machines/windows/expand-os-disk#expand-without-downtime) respectively.
  ///
  /// &gt; **NOTE:** If No Downtime Resizing is not available, be aware that changing this value is disruptive if the disk is attached to a Virtual Machine. The VM will be shut down and de-allocated as required by Azure to action the change. The provider will attempt to start the machine again after the update if it was in a `running` state when the apply was started.
  ///
  /// &gt; **NOTE:** When upgrading `diskSizeGb` from a value less than 4095 to one greater than 4095, and if `storageAccountType` is not set to `PremiumV2_LRS` or `UltraSSD_LRS`, the disk will be detached from its associated Virtual Machine as required by Azure to action the change. Terraform will attempt to reattach the disk again after the update.
  ///
  /// &gt; **Note:** Expanding Ultra Disks and Premium SSD v2 disks without downtime has additional limitations. Allow up to 10 minutes for the correct size to be reflected, and a `rescan` function may be required. For more details, refer to [Expand with Ultra Disks and Premium SSD v2](https://learn.microsoft.com/azure/virtual-machines/linux/expand-disks?tabs=ubuntu#expand-with-ultra-disks-and-premium-ssd-v2).
  final pulumi.Input<int?>? diskSizeGb,

  /// Specifies the Edge Zone within the Azure Region where this Managed Disk should exist. Changing this forces a new Managed Disk to be created.
  final pulumi.Input<String?>? edgeZone,

  /// A `encryptionSettings` block as defined below.
  ///
  /// &gt; **NOTE:** Removing `encryptionSettings` forces a new resource to be created.
  final pulumi.Input<ManagedDiskEncryptionSettings?>? encryptionSettings,

  /// ID of a Gallery Image Version to copy when `createOption` is `FromImage`. This field cannot be specified if imageReferenceId is specified. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? galleryImageReferenceId,

  /// The HyperV Generation of the Disk when the source of an `Import` or `Copy` operation targets a source that contains an operating system. Possible values are `V1` and `V2`. For `ImportSecure` it must be set to `V2`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? hyperVGeneration,

  /// ID of an existing platform/marketplace disk image to copy when `createOption` is `FromImage`. This field cannot be specified if galleryImageReferenceId is specified. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? imageReferenceId,

  /// Specified the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Logical Sector Size. Possible values are: `512` and `4096`. Defaults to `4096`. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** Setting logical sector size is supported only with `UltraSSD_LRS` disks and `PremiumV2_LRS` disks.
  final pulumi.Input<int?>? logicalSectorSize,

  /// The maximum number of VMs that can attach to the disk at the same time. Value greater than one indicates a disk that can be mounted on multiple VMs at the same time.
  ///
  /// &gt; **Note:** Premium SSD maxShares limit: `P15` and `P20` disks: 2. `P30`,`P40`,`P50` disks: 5. `P60`,`P70`,`P80` disks: 10. For ultra disks the `maxShares` minimum value is 1 and the maximum is 5.
  final pulumi.Input<int?>? maxShares,

  /// Specifies the name of the Managed Disk. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Policy for accessing the disk via network. Allowed values are `AllowAll`, `AllowPrivate`, and `DenyAll`. Defaults to `AllowAll`.
  final pulumi.Input<String?>? networkAccessPolicy,

  /// Specifies if On-Demand Bursting is enabled for the Managed Disk.
  ///
  /// &gt; **Note:** Credit-Based Bursting is enabled by default on all eligible disks. More information on [Credit-Based and On-Demand Bursting can be found in the documentation](https://docs.microsoft.com/azure/virtual-machines/disk-bursting#disk-level-bursting).
  final pulumi.Input<bool?>? onDemandBurstingEnabled,

  /// Specifies whether this Managed Disk should be optimized for frequent disk attachments (where a disk is attached/detached more than 5 times in a day). Defaults to `false`.
  ///
  /// &gt; **Note:** Setting `optimizedFrequentAttachEnabled` to `true` causes the disks to not align with the fault domain of the Virtual Machine, which can have operational implications.
  final pulumi.Input<bool?>? optimizedFrequentAttachEnabled,

  /// Specify a value when the source of an `Import`, `ImportSecure` or `Copy` operation targets a source that contains an operating system. Valid values are `Linux` or `Windows`.
  final pulumi.Input<String?>? osType,

  /// Specifies whether Performance Plus is enabled for this Managed Disk. Defaults to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? performancePlusEnabled,

  /// Whether it is allowed to access the disk via public network. Defaults to `true`.
  ///
  /// For more information on managed disks, such as sizing options and pricing, please check out the [Azure Documentation](https://docs.microsoft.com/azure/storage/storage-managed-disks-overview).
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// The name of the Resource Group where the Managed Disk should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The ID of the Disk Encryption Set which should be used to Encrypt this OS Disk when the Virtual Machine is a Confidential VM. Conflicts with `diskEncryptionSetId`. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** `secureVmDiskEncryptionSetId` can only be specified when `securityType` is set to `ConfidentialVM_DiskEncryptedWithCustomerKey`.
  final pulumi.Input<String?>? secureVmDiskEncryptionSetId,

  /// Security Type of the Managed Disk when it is used for a Confidential VM. Possible values are `ConfidentialVM_VMGuestStateOnlyEncryptedWithPlatformKey`, `ConfidentialVM_DiskEncryptedWithPlatformKey` and `ConfidentialVM_DiskEncryptedWithCustomerKey`. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** When `securityType` is set to `ConfidentialVM_DiskEncryptedWithCustomerKey` the value of `createOption` must be one of `FromImage` or `ImportSecure`.
  ///
  ///
  /// &gt; **NOTE:** `securityType` cannot be specified when `trustedLaunchEnabled` is set to true.
  ///
  /// &gt; **NOTE:** `secureVmDiskEncryptionSetId` must be specified when `securityType` is set to `ConfidentialVM_DiskEncryptedWithCustomerKey`.
  final pulumi.Input<String?>? securityType,

  /// The ID of an existing Managed Disk or Snapshot to copy when `createOption` is `Copy` or the recovery point to restore when `createOption` is `Restore`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? sourceResourceId,

  /// URI to a valid VHD file to be used when `createOption` is `Import` or `ImportSecure`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? sourceUri,

  /// The ID of the Storage Account where the `sourceUri` is located. Required when `createOption` is set to `Import` or `ImportSecure`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? storageAccountId,

  /// The type of storage to use for the managed disk. Possible values are `Standard_LRS`, `StandardSSD_ZRS`, `Premium_LRS`, `PremiumV2_LRS`, `Premium_ZRS`, `StandardSSD_LRS` or `UltraSSD_LRS`.
  ///
  /// &gt; **Note:** Azure Ultra Disk Storage is only available in a region that support availability zones and can only enabled on the following VM series: `ESv3`, `DSv3`, `FSv3`, `LSv2`, `M` and `Mv2`. For more information see the `Azure Ultra Disk Storage` [product documentation](https://docs.microsoft.com/azure/virtual-machines/windows/disks-enable-ultra-ssd).
  required final pulumi.Input<String> storageAccountType,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The disk performance tier to use. Possible values are documented [here](https://docs.microsoft.com/azure/virtual-machines/disks-change-performance). This feature is currently supported only for premium SSDs.
  ///
  /// &gt; **NOTE:** Changing this value is disruptive if the disk is attached to a Virtual Machine. The VM will be shut down and de-allocated as required by Azure to action the change. Terraform will attempt to start the machine again after the update if it was in a `running` state when the apply was started.
  final pulumi.Input<String?>? tier,

  /// Specifies if Trusted Launch is enabled for the Managed Disk. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Trusted Launch can only be enabled when `createOption` is `FromImage` or `Import`.
  final pulumi.Input<bool?>? trustedLaunchEnabled,

  /// Specifies the size of the managed disk to create in bytes. Required when `createOption` is `Upload`. The value must be equal to the source disk to be copied in bytes. Source disk size could be calculated with `ls -l` or `wc -c`. More information can be found at [Copy a managed disk](https://learn.microsoft.com/en-us/azure/virtual-machines/linux/disks-upload-vhd-to-managed-disk-cli#copy-a-managed-disk). Changing this forces a new resource to be created.
  final pulumi.Input<int?>? uploadSizeBytes,

  /// Specifies the Availability Zone in which this Managed Disk should be located. Changing this property forces a new resource to be created.
  ///
  /// &gt; **Note:** Availability Zones are [only supported in select regions at this time](https://docs.microsoft.com/azure/availability-zones/az-overview).
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createOption': createOption,
      'diskAccessId': ?diskAccessId,
      'diskEncryptionSetId': ?diskEncryptionSetId,
      'diskIopsReadOnly': ?diskIopsReadOnly,
      'diskIopsReadWrite': ?diskIopsReadWrite,
      'diskMbpsReadOnly': ?diskMbpsReadOnly,
      'diskMbpsReadWrite': ?diskMbpsReadWrite,
      'diskSizeGb': ?diskSizeGb,
      'edgeZone': ?edgeZone,
      'encryptionSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedDiskEncryptionSettings,
            Map<String, dynamic>
          >(encryptionSettings, (value) => value.toMap()),
      'galleryImageReferenceId': ?galleryImageReferenceId,
      'hyperVGeneration': ?hyperVGeneration,
      'imageReferenceId': ?imageReferenceId,
      'location': ?location,
      'logicalSectorSize': ?logicalSectorSize,
      'maxShares': ?maxShares,
      'name': ?name,
      'networkAccessPolicy': ?networkAccessPolicy,
      'onDemandBurstingEnabled': ?onDemandBurstingEnabled,
      'optimizedFrequentAttachEnabled': ?optimizedFrequentAttachEnabled,
      'osType': ?osType,
      'performancePlusEnabled': ?performancePlusEnabled,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'resourceGroupName': resourceGroupName,
      'secureVmDiskEncryptionSetId': ?secureVmDiskEncryptionSetId,
      'securityType': ?securityType,
      'sourceResourceId': ?sourceResourceId,
      'sourceUri': ?sourceUri,
      'storageAccountId': ?storageAccountId,
      'storageAccountType': storageAccountType,
      'tags': ?tags,
      'tier': ?tier,
      'trustedLaunchEnabled': ?trustedLaunchEnabled,
      'uploadSizeBytes': ?uploadSizeBytes,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createOption: pulumi.decodeInput(
        map['createOption'],
        pulumi.decodeString,
      ),
      diskAccessId: pulumi.decodeOptionalInput(
        map['diskAccessId'],
        pulumi.decodeString,
      ),
      diskEncryptionSetId: pulumi.decodeOptionalInput(
        map['diskEncryptionSetId'],
        pulumi.decodeString,
      ),
      diskIopsReadOnly: pulumi.decodeOptionalInput(
        map['diskIopsReadOnly'],
        pulumi.decodeInt,
      ),
      diskIopsReadWrite: pulumi.decodeOptionalInput(
        map['diskIopsReadWrite'],
        pulumi.decodeInt,
      ),
      diskMbpsReadOnly: pulumi.decodeOptionalInput(
        map['diskMbpsReadOnly'],
        pulumi.decodeInt,
      ),
      diskMbpsReadWrite: pulumi.decodeOptionalInput(
        map['diskMbpsReadWrite'],
        pulumi.decodeInt,
      ),
      diskSizeGb: pulumi.decodeOptionalInput(
        map['diskSizeGb'],
        pulumi.decodeInt,
      ),
      edgeZone: pulumi.decodeOptionalInput(
        map['edgeZone'],
        pulumi.decodeString,
      ),
      encryptionSettings: pulumi.decodeOptionalObjectInput(
        map['encryptionSettings'],
        ManagedDiskEncryptionSettings.fromMap,
      ),
      galleryImageReferenceId: pulumi.decodeOptionalInput(
        map['galleryImageReferenceId'],
        pulumi.decodeString,
      ),
      hyperVGeneration: pulumi.decodeOptionalInput(
        map['hyperVGeneration'],
        pulumi.decodeString,
      ),
      imageReferenceId: pulumi.decodeOptionalInput(
        map['imageReferenceId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      logicalSectorSize: pulumi.decodeOptionalInput(
        map['logicalSectorSize'],
        pulumi.decodeInt,
      ),
      maxShares: pulumi.decodeOptionalInput(map['maxShares'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkAccessPolicy: pulumi.decodeOptionalInput(
        map['networkAccessPolicy'],
        pulumi.decodeString,
      ),
      onDemandBurstingEnabled: pulumi.decodeOptionalInput(
        map['onDemandBurstingEnabled'],
        pulumi.decodeBool,
      ),
      optimizedFrequentAttachEnabled: pulumi.decodeOptionalInput(
        map['optimizedFrequentAttachEnabled'],
        pulumi.decodeBool,
      ),
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
      performancePlusEnabled: pulumi.decodeOptionalInput(
        map['performancePlusEnabled'],
        pulumi.decodeBool,
      ),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secureVmDiskEncryptionSetId: pulumi.decodeOptionalInput(
        map['secureVmDiskEncryptionSetId'],
        pulumi.decodeString,
      ),
      securityType: pulumi.decodeOptionalInput(
        map['securityType'],
        pulumi.decodeString,
      ),
      sourceResourceId: pulumi.decodeOptionalInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
      sourceUri: pulumi.decodeOptionalInput(
        map['sourceUri'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeOptionalInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      storageAccountType: pulumi.decodeInput(
        map['storageAccountType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
      trustedLaunchEnabled: pulumi.decodeOptionalInput(
        map['trustedLaunchEnabled'],
        pulumi.decodeBool,
      ),
      uploadSizeBytes: pulumi.decodeOptionalInput(
        map['uploadSizeBytes'],
        pulumi.decodeInt,
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}

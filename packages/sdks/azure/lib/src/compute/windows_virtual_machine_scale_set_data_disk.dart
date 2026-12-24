// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsVirtualMachineScaleSetDataDisk({
  /// The type of Caching which should be used for this Data Disk. Possible values are `None`, `ReadOnly` and `ReadWrite`.
  required final pulumi.Input<String> caching,

  /// The create option which should be used for this Data Disk. Possible values are `Empty` and `FromImage`. Defaults to `Empty`. (`FromImage` should only be used if the source image includes data disks).
  final pulumi.Input<String?>? createOption,

  /// The ID of the Disk Encryption Set which should be used to encrypt this Data Disk. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The Disk Encryption Set must have the `Reader` Role Assignment scoped on the Key Vault - in addition to an Access Policy to the Key Vault
  ///
  /// &gt; **Note:** Disk Encryption Sets are in Public Preview in a limited set of regions
  final pulumi.Input<String?>? diskEncryptionSetId,

  /// Specifies the Read-Write IOPS for this Data Disk. Only settable when `storageAccountType` is `PremiumV2_LRS` or `UltraSSD_LRS`.
  final pulumi.Input<int?>? diskIopsReadWrite,

  /// Specifies the bandwidth in MB per second for this Data Disk. Only settable when `storageAccountType` is `PremiumV2_LRS` or `UltraSSD_LRS`.
  final pulumi.Input<int?>? diskMbpsReadWrite,

  /// The size of the Data Disk which should be created.
  required final pulumi.Input<int> diskSizeGb,

  /// The Logical Unit Number of the Data Disk, which must be unique within the Virtual Machine.
  required final pulumi.Input<int> lun,

  /// The name of the Data Disk.
  final pulumi.Input<String?>? name,

  /// The Type of Storage Account which should back this Data Disk. Possible values include `Standard_LRS`, `StandardSSD_LRS`, `StandardSSD_ZRS`, `Premium_LRS`, `PremiumV2_LRS`, `Premium_ZRS` and `UltraSSD_LRS`.
  ///
  /// &gt; **Note:** `UltraSSD_LRS` is only supported when `ultraSsdEnabled` within the `additionalCapabilities` block is enabled.
  required final pulumi.Input<String> storageAccountType,
  final pulumi.Input<int?>? ultraSsdDiskIopsReadWrite,
  final pulumi.Input<int?>? ultraSsdDiskMbpsReadWrite,

  /// Should Write Accelerator be enabled for this Data Disk? Defaults to `false`.
  ///
  /// &gt; **Note:** This requires that the `storageAccountType` is set to `Premium_LRS` and that `caching` is set to `None`.
  final pulumi.Input<bool?>? writeAcceleratorEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caching': caching,
      'createOption': ?createOption,
      'diskEncryptionSetId': ?diskEncryptionSetId,
      'diskIopsReadWrite': ?diskIopsReadWrite,
      'diskMbpsReadWrite': ?diskMbpsReadWrite,
      'diskSizeGb': diskSizeGb,
      'lun': lun,
      'name': ?name,
      'storageAccountType': storageAccountType,
      'ultraSsdDiskIopsReadWrite': ?ultraSsdDiskIopsReadWrite,
      'ultraSsdDiskMbpsReadWrite': ?ultraSsdDiskMbpsReadWrite,
      'writeAcceleratorEnabled': ?writeAcceleratorEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caching: pulumi.decodeInput(map['caching'], pulumi.decodeString),
      createOption: pulumi.decodeOptionalInput(
        map['createOption'],
        pulumi.decodeString,
      ),
      diskEncryptionSetId: pulumi.decodeOptionalInput(
        map['diskEncryptionSetId'],
        pulumi.decodeString,
      ),
      diskIopsReadWrite: pulumi.decodeOptionalInput(
        map['diskIopsReadWrite'],
        pulumi.decodeInt,
      ),
      diskMbpsReadWrite: pulumi.decodeOptionalInput(
        map['diskMbpsReadWrite'],
        pulumi.decodeInt,
      ),
      diskSizeGb: pulumi.decodeInput(map['diskSizeGb'], pulumi.decodeInt),
      lun: pulumi.decodeInput(map['lun'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      storageAccountType: pulumi.decodeInput(
        map['storageAccountType'],
        pulumi.decodeString,
      ),
      ultraSsdDiskIopsReadWrite: pulumi.decodeOptionalInput(
        map['ultraSsdDiskIopsReadWrite'],
        pulumi.decodeInt,
      ),
      ultraSsdDiskMbpsReadWrite: pulumi.decodeOptionalInput(
        map['ultraSsdDiskMbpsReadWrite'],
        pulumi.decodeInt,
      ),
      writeAcceleratorEnabled: pulumi.decodeOptionalInput(
        map['writeAcceleratorEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}

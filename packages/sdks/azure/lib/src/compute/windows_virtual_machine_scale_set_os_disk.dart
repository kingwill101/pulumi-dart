// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'windows_virtual_machine_scale_set_os_disk_diff_disk_settings.dart';

class const WindowsVirtualMachineScaleSetOsDisk({
  /// The Type of Caching which should be used for the Internal OS Disk. Possible values are `None`, `ReadOnly` and `ReadWrite`.
  required final pulumi.Input<String> caching,

  /// A `diffDiskSettings` block as defined above. Changing this forces a new resource to be created.
  final pulumi.Input<WindowsVirtualMachineScaleSetOsDiskDiffDiskSettings?>?
  diffDiskSettings,

  /// The ID of the Disk Encryption Set which should be used to encrypt this OS Disk. Conflicts with `secureVmDiskEncryptionSetId`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The Disk Encryption Set must have the `Reader` Role Assignment scoped on the Key Vault - in addition to an Access Policy to the Key Vault
  ///
  /// &gt; **Note:** Disk Encryption Sets are in Public Preview in a limited set of regions
  final pulumi.Input<String?>? diskEncryptionSetId,

  /// The Size of the Internal OS Disk in GB, if you wish to vary from the size used in the image this Virtual Machine Scale Set is sourced from.
  ///
  /// &gt; **Note:** If specified this must be equal to or larger than the size of the Image the VM Scale Set is based on. When creating a larger disk than exists in the image you'll need to repartition the disk to use the remaining space.
  final pulumi.Input<int?>? diskSizeGb,

  /// The ID of the Disk Encryption Set which should be used to Encrypt the OS Disk when the Virtual Machine Scale Set is Confidential VMSS. Conflicts with `diskEncryptionSetId`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** `secureVmDiskEncryptionSetId` can only be specified when `securityEncryptionType` is set to `DiskWithVMGuestState`.
  final pulumi.Input<String?>? secureVmDiskEncryptionSetId,

  /// Encryption Type when the Virtual Machine Scale Set is Confidential VMSS. Possible values are `VMGuestStateOnly` and `DiskWithVMGuestState`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** `vtpmEnabled` must be set to `true` when `securityEncryptionType` is specified.
  ///
  /// &gt; **Note:** `encryptionAtHostEnabled` cannot be set to `true` when `securityEncryptionType` is set to `DiskWithVMGuestState`.
  final pulumi.Input<String?>? securityEncryptionType,

  /// The Type of Storage Account which should back this the Internal OS Disk. Possible values include `Standard_LRS`, `StandardSSD_LRS`, `StandardSSD_ZRS`, `Premium_LRS` and `Premium_ZRS`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> storageAccountType,

  /// Should Write Accelerator be Enabled for this OS Disk? Defaults to `false`.
  ///
  /// &gt; **Note:** This requires that the `storageAccountType` is set to `Premium_LRS` and that `caching` is set to `None`.
  final pulumi.Input<bool?>? writeAcceleratorEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caching': caching,
      'diffDiskSettings':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsVirtualMachineScaleSetOsDiskDiffDiskSettings,
            Map<String, dynamic>
          >(diffDiskSettings, (value) => value.toMap()),
      'diskEncryptionSetId': ?diskEncryptionSetId,
      'diskSizeGb': ?diskSizeGb,
      'secureVmDiskEncryptionSetId': ?secureVmDiskEncryptionSetId,
      'securityEncryptionType': ?securityEncryptionType,
      'storageAccountType': storageAccountType,
      'writeAcceleratorEnabled': ?writeAcceleratorEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caching: pulumi.decodeInput(map['caching'], pulumi.decodeString),
      diffDiskSettings: pulumi.decodeOptionalObjectInput(
        map['diffDiskSettings'],
        WindowsVirtualMachineScaleSetOsDiskDiffDiskSettings.fromMap,
      ),
      diskEncryptionSetId: pulumi.decodeOptionalInput(
        map['diskEncryptionSetId'],
        pulumi.decodeString,
      ),
      diskSizeGb: pulumi.decodeOptionalInput(
        map['diskSizeGb'],
        pulumi.decodeInt,
      ),
      secureVmDiskEncryptionSetId: pulumi.decodeOptionalInput(
        map['secureVmDiskEncryptionSetId'],
        pulumi.decodeString,
      ),
      securityEncryptionType: pulumi.decodeOptionalInput(
        map['securityEncryptionType'],
        pulumi.decodeString,
      ),
      storageAccountType: pulumi.decodeInput(
        map['storageAccountType'],
        pulumi.decodeString,
      ),
      writeAcceleratorEnabled: pulumi.decodeOptionalInput(
        map['writeAcceleratorEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}

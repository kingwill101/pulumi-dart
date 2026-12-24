// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'windows_virtual_machine_os_disk_diff_disk_settings.dart';

class const WindowsVirtualMachineOsDisk({
  /// The Type of Caching which should be used for the Internal OS Disk. Possible values are `None`, `ReadOnly` and `ReadWrite`.
  required final pulumi.Input<String> caching,

  /// A `diffDiskSettings` block as defined above. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** `diffDiskSettings` can only be set when `caching` is set to `ReadOnly`. More information can be found [here](https://docs.microsoft.com/azure/virtual-machines/ephemeral-os-disks-deploy#vm-template-deployment). Additionally, this property cannot be set when an existing Managed Disk is used to create the Virtual Machine by setting `osManagedDiskId`.
  final pulumi.Input<WindowsVirtualMachineOsDiskDiffDiskSettings?>?
  diffDiskSettings,

  /// The ID of the Disk Encryption Set which should be used to Encrypt this OS Disk. Conflicts with `secureVmDiskEncryptionSetId`.
  ///
  /// &gt; **NOTE:** The Disk Encryption Set must have the `Reader` Role Assignment scoped on the Key Vault - in addition to an Access Policy to the Key Vault
  final pulumi.Input<String?>? diskEncryptionSetId,

  /// The Size of the Internal OS Disk in GB, if you wish to vary from the size used in the image this Virtual Machine is sourced from.
  ///
  /// &gt; **NOTE:** If specified this must be equal to or larger than the size of the Image the Virtual Machine is based on. When creating a larger disk than exists in the image you'll need to repartition the disk to use the remaining space.
  final pulumi.Input<int?>? diskSizeGb,

  /// The ID of the OS disk.
  final pulumi.Input<String?>? id,

  /// The name which should be used for the Internal OS Disk. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** a value for `name` cannot be specified if/when the Virtual Machine has been created using an existing Managed Disk for the OS by setting `osManagedDiskId`.
  final pulumi.Input<String?>? name,

  /// The ID of the Disk Encryption Set which should be used to Encrypt this OS Disk when the Virtual Machine is a Confidential VM. Conflicts with `diskEncryptionSetId`. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** `secureVmDiskEncryptionSetId` can only be specified when `securityEncryptionType` is set to `DiskWithVMGuestState`.
  final pulumi.Input<String?>? secureVmDiskEncryptionSetId,

  /// Encryption Type when the Virtual Machine is a Confidential VM. Possible values are `VMGuestStateOnly` and `DiskWithVMGuestState`. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** `vtpmEnabled` must be set to `true` when `securityEncryptionType` is specified.
  ///
  /// &gt; **NOTE:** `encryptionAtHostEnabled` cannot be set to `true` when `securityEncryptionType` is set to `DiskWithVMGuestState`.
  final pulumi.Input<String?>? securityEncryptionType,

  /// The Type of Storage Account which should back this the Internal OS Disk. Possible values are `Standard_LRS`, `StandardSSD_LRS`, `Premium_LRS`, `StandardSSD_ZRS` and `Premium_ZRS`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** This is required unless using an existing OS Managed Disk by specifying `osManagedDiskId`.
  final pulumi.Input<String?>? storageAccountType,

  /// Should Write Accelerator be Enabled for this OS Disk? Defaults to `false`.
  ///
  /// &gt; **NOTE:** This requires that the `storageAccountType` is set to `Premium_LRS` and that `caching` is set to `None`.
  final pulumi.Input<bool?>? writeAcceleratorEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caching': caching,
      'diffDiskSettings':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsVirtualMachineOsDiskDiffDiskSettings,
            Map<String, dynamic>
          >(diffDiskSettings, (value) => value.toMap()),
      'diskEncryptionSetId': ?diskEncryptionSetId,
      'diskSizeGb': ?diskSizeGb,
      'id': ?id,
      'name': ?name,
      'secureVmDiskEncryptionSetId': ?secureVmDiskEncryptionSetId,
      'securityEncryptionType': ?securityEncryptionType,
      'storageAccountType': ?storageAccountType,
      'writeAcceleratorEnabled': ?writeAcceleratorEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caching: pulumi.decodeInput(map['caching'], pulumi.decodeString),
      diffDiskSettings: pulumi.decodeOptionalObjectInput(
        map['diffDiskSettings'],
        WindowsVirtualMachineOsDiskDiffDiskSettings.fromMap,
      ),
      diskEncryptionSetId: pulumi.decodeOptionalInput(
        map['diskEncryptionSetId'],
        pulumi.decodeString,
      ),
      diskSizeGb: pulumi.decodeOptionalInput(
        map['diskSizeGb'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      secureVmDiskEncryptionSetId: pulumi.decodeOptionalInput(
        map['secureVmDiskEncryptionSetId'],
        pulumi.decodeString,
      ),
      securityEncryptionType: pulumi.decodeOptionalInput(
        map['securityEncryptionType'],
        pulumi.decodeString,
      ),
      storageAccountType: pulumi.decodeOptionalInput(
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

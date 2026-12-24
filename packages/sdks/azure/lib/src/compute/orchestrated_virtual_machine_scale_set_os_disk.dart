// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'orchestrated_virtual_machine_scale_set_os_disk_diff_disk_settings.dart';

class const OrchestratedVirtualMachineScaleSetOsDisk({
  /// The Type of Caching which should be used for the Internal OS Disk. Possible values are `None`, `ReadOnly`, and `ReadWrite`.
  required final pulumi.Input<String> caching,

  /// A `diffDiskSettings` block as defined above. Changing this forces a new resource to be created.
  final pulumi.Input<OrchestratedVirtualMachineScaleSetOsDiskDiffDiskSettings?>?
  diffDiskSettings,

  /// The ID of the Disk Encryption Set which should be used to encrypt this OS Disk. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Disk Encryption Sets are in Public Preview in a limited set of regions.
  final pulumi.Input<String?>? diskEncryptionSetId,

  /// The Size of the Internal OS Disk in GB, if you wish to vary from the size used in the image this Virtual Machine Scale Set is sourced from.
  final pulumi.Input<int?>? diskSizeGb,

  /// The Type of Storage Account which should back the Internal OS Disk. Possible values are `Standard_LRS`, `StandardSSD_LRS`, `StandardSSD_ZRS`, `Premium_LRS`, and `Premium_ZRS`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> storageAccountType,

  /// Specifies if Write Accelerator is enabled on the OS Disk. Defaults to `false`.
  final pulumi.Input<bool?>? writeAcceleratorEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caching': caching,
      'diffDiskSettings':
          ?pulumi.Input.mapOptionalInputValue<
            OrchestratedVirtualMachineScaleSetOsDiskDiffDiskSettings,
            Map<String, dynamic>
          >(diffDiskSettings, (value) => value.toMap()),
      'diskEncryptionSetId': ?diskEncryptionSetId,
      'diskSizeGb': ?diskSizeGb,
      'storageAccountType': storageAccountType,
      'writeAcceleratorEnabled': ?writeAcceleratorEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caching: pulumi.decodeInput(map['caching'], pulumi.decodeString),
      diffDiskSettings: pulumi.decodeOptionalObjectInput(
        map['diffDiskSettings'],
        OrchestratedVirtualMachineScaleSetOsDiskDiffDiskSettings.fromMap,
      ),
      diskEncryptionSetId: pulumi.decodeOptionalInput(
        map['diskEncryptionSetId'],
        pulumi.decodeString,
      ),
      diskSizeGb: pulumi.decodeOptionalInput(
        map['diskSizeGb'],
        pulumi.decodeInt,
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

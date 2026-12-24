// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScaleSetStorageProfileDataDisk({
  /// Specifies the caching requirements. Possible values include: `None` (default), `ReadOnly`, `ReadWrite`.
  final pulumi.Input<String?>? caching,

  /// Specifies how the data disk should be created. The only possible options are `FromImage` and `Empty`.
  required final pulumi.Input<String> createOption,

  /// Specifies the size of the disk in GB. This element is required when creating an empty disk.
  final pulumi.Input<int?>? diskSizeGb,

  /// Specifies the Logical Unit Number of the disk in each virtual machine in the scale set.
  required final pulumi.Input<int> lun,

  /// Specifies the type of managed disk to create. Value must be either `Standard_LRS`, `StandardSSD_LRS` or `Premium_LRS`.
  final pulumi.Input<String?>? managedDiskType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caching': ?caching,
      'createOption': createOption,
      'diskSizeGb': ?diskSizeGb,
      'lun': lun,
      'managedDiskType': ?managedDiskType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caching: pulumi.decodeOptionalInput(map['caching'], pulumi.decodeString),
      createOption: pulumi.decodeInput(
        map['createOption'],
        pulumi.decodeString,
      ),
      diskSizeGb: pulumi.decodeOptionalInput(
        map['diskSizeGb'],
        pulumi.decodeInt,
      ),
      lun: pulumi.decodeInput(map['lun'], pulumi.decodeInt),
      managedDiskType: pulumi.decodeOptionalInput(
        map['managedDiskType'],
        pulumi.decodeString,
      ),
    );
  }
}

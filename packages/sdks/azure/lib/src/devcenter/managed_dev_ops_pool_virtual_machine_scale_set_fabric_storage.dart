// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedDevOpsPoolVirtualMachineScaleSetFabricStorage({
  /// The type of caching for the data disk. Possible values are `ReadOnly` and `ReadWrite`.
  final pulumi.Input<String?>? caching,

  /// The initial disk size in gigabytes. Possible values range between `1` and `32767`.
  required final pulumi.Input<int> diskSizeInGb,

  /// The drive letter for the data disk.
  final pulumi.Input<String?>? driveLetter,

  /// The storage account type of the data disk. Possible values are `Premium_LRS`, `Premium_ZRS`, `Standard_LRS`, `StandardSSD_LRS`, and `StandardSSD_ZRS`. Defaults to `Standard_LRS`.
  final pulumi.Input<String?>? storageAccountType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caching': ?caching,
      'diskSizeInGb': diskSizeInGb,
      'driveLetter': ?driveLetter,
      'storageAccountType': ?storageAccountType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caching: pulumi.decodeOptionalInput(map['caching'], pulumi.decodeString),
      diskSizeInGb: pulumi.decodeInput(map['diskSizeInGb'], pulumi.decodeInt),
      driveLetter: pulumi.decodeOptionalInput(
        map['driveLetter'],
        pulumi.decodeString,
      ),
      storageAccountType: pulumi.decodeOptionalInput(
        map['storageAccountType'],
        pulumi.decodeString,
      ),
    );
  }
}

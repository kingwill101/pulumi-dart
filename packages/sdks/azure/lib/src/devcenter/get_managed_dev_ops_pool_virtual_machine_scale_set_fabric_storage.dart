// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetManagedDevOpsPoolVirtualMachineScaleSetFabricStorage({
  /// The type of caching for the data disk.
  required final pulumi.Input<String> caching,

  /// The initial disk size in gigabytes.
  required final pulumi.Input<int> diskSizeInGb,

  /// The drive letter for the data disk.
  required final pulumi.Input<String> driveLetter,

  /// The storage account type of the data disk.
  required final pulumi.Input<String> storageAccountType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caching': caching,
      'diskSizeInGb': diskSizeInGb,
      'driveLetter': driveLetter,
      'storageAccountType': storageAccountType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caching: pulumi.decodeInput(map['caching'], pulumi.decodeString),
      diskSizeInGb: pulumi.decodeInput(map['diskSizeInGb'], pulumi.decodeInt),
      driveLetter: pulumi.decodeInput(map['driveLetter'], pulumi.decodeString),
      storageAccountType: pulumi.decodeInput(
        map['storageAccountType'],
        pulumi.decodeString,
      ),
    );
  }
}

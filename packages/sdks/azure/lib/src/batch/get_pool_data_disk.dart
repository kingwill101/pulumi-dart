// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPoolDataDisk({
  /// The caching mode of data disks.
  required final pulumi.Input<String> caching,

  /// The initial disk size in GB when creating new data disk.
  required final pulumi.Input<int> diskSizeGb,

  /// The lun is used to uniquely identify each data disk.
  required final pulumi.Input<int> lun,

  /// The storage account type to be used for the data disk.
  required final pulumi.Input<String> storageAccountType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caching': caching,
      'diskSizeGb': diskSizeGb,
      'lun': lun,
      'storageAccountType': storageAccountType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caching: pulumi.decodeInput(map['caching'], pulumi.decodeString),
      diskSizeGb: pulumi.decodeInput(map['diskSizeGb'], pulumi.decodeInt),
      lun: pulumi.decodeInput(map['lun'], pulumi.decodeInt),
      storageAccountType: pulumi.decodeInput(
        map['storageAccountType'],
        pulumi.decodeString,
      ),
    );
  }
}

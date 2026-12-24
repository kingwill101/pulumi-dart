// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines an Aml Instance DataDisk.
class ComputeInstanceDataDiskResponse {
  /// Caching type of Data Disk.
  final pulumi.Input<String?>? caching;

  /// The initial disk size in gigabytes.
  final pulumi.Input<int?>? diskSizeGB;

  /// The lun is used to uniquely identify each data disk. If attaching multiple disks, each should have a distinct lun.
  final pulumi.Input<int?>? lun;

  /// type of this storage account.
  final pulumi.Input<String?>? storageAccountType;

  /// Creates a new [ComputeInstanceDataDiskResponse].
  /// [caching] Caching type of Data Disk.
  /// [diskSizeGB] The initial disk size in gigabytes.
  /// [lun] The lun is used to uniquely identify each data disk. If attaching multiple disks, each should have a distinct lun.
  /// [storageAccountType] type of this storage account.
  new({
    this.caching,
    this.diskSizeGB,
    this.lun,
    pulumi.Input<String?>? storageAccountType,
  }) : storageAccountType =
           storageAccountType ?? pulumi.Input.fromValue('Standard_LRS');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caching': ?caching,
      'diskSizeGB': ?diskSizeGB,
      'lun': ?lun,
      'storageAccountType': ?storageAccountType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caching: pulumi.decodeOptionalInput(map['caching'], pulumi.decodeString),
      diskSizeGB: pulumi.decodeOptionalInput(
        map['diskSizeGB'],
        pulumi.decodeInt,
      ),
      lun: pulumi.decodeOptionalInput(map['lun'], pulumi.decodeInt),
      storageAccountType: pulumi.decodeOptionalInput(
        map['storageAccountType'],
        pulumi.decodeString,
      ),
    );
  }
}

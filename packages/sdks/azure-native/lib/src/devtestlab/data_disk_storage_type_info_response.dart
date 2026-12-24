// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Storage information about the data disks present in the custom image
class const DataDiskStorageTypeInfoResponse({
  /// Disk Lun
  final pulumi.Input<String?>? lun,

  /// Disk Storage Type
  final pulumi.Input<String?>? storageType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'lun': ?lun, 'storageType': ?storageType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lun: pulumi.decodeOptionalInput(map['lun'], pulumi.decodeString),
      storageType: pulumi.decodeOptionalInput(
        map['storageType'],
        pulumi.decodeString,
      ),
    );
  }
}

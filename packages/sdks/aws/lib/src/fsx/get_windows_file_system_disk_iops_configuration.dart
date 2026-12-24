// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWindowsFileSystemDiskIopsConfiguration({
  /// Total number of SSD IOPS provisioned for the file system.
  required final pulumi.Input<int> iops,

  /// Mode for the number of IOPS for the file system.
  required final pulumi.Input<String> mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'iops': iops, 'mode': mode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iops: pulumi.decodeInput(map['iops'], pulumi.decodeInt),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
    );
  }
}

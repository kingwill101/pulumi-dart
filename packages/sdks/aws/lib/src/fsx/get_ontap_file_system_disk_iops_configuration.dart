// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetOntapFileSystemDiskIopsConfiguration({
  /// Total number of SSD IOPS provisioned for the file system.
  required final pulumi.Input<int> iops,

  /// Whether the file system is using the `AUTOMATIC` setting of SSD IOPS of 3 IOPS per GB of storage capacity, or if it using a `USER_PROVISIONED` value.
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

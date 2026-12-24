// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OntapFileSystemDiskIopsConfiguration({
  /// Total number of SSD IOPS provisioned for the file system.
  final pulumi.Input<int?>? iops,

  /// Whether the number of IOPS for the file system is using the system. Valid values are `AUTOMATIC` and `USER_PROVISIONED`. Default value is `AUTOMATIC`.
  final pulumi.Input<String?>? mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'iops': ?iops, 'mode': ?mode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iops: pulumi.decodeOptionalInput(map['iops'], pulumi.decodeInt),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
    );
  }
}

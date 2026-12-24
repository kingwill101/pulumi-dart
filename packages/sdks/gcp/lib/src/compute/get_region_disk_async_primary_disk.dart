// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegionDiskAsyncPrimaryDisk({
  /// Primary disk for asynchronous disk replication.
  required final pulumi.Input<String> disk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'disk': disk};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(disk: pulumi.decodeInput(map['disk'], pulumi.decodeString));
  }
}

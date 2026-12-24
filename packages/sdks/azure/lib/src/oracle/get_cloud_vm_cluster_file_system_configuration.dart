// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCloudVmClusterFileSystemConfiguration({
  /// The mount path of the file system.
  required final pulumi.Input<String> mountPoint,

  /// The size of the virtual machine's file system.
  required final pulumi.Input<int> sizeInGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mountPoint': mountPoint, 'sizeInGb': sizeInGb};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mountPoint: pulumi.decodeInput(map['mountPoint'], pulumi.decodeString),
      sizeInGb: pulumi.decodeInput(map['sizeInGb'], pulumi.decodeInt),
    );
  }
}

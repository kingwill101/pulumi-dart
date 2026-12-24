// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CloudVmClusterFileSystemConfiguration({
  /// The mount path of the file system.
  final pulumi.Input<String?>? mountPoint,

  /// The size of the virtual machine's file system.
  final pulumi.Input<int?>? sizeInGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mountPoint': ?mountPoint, 'sizeInGb': ?sizeInGb};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mountPoint: pulumi.decodeOptionalInput(
        map['mountPoint'],
        pulumi.decodeString,
      ),
      sizeInGb: pulumi.decodeOptionalInput(map['sizeInGb'], pulumi.decodeInt),
    );
  }
}

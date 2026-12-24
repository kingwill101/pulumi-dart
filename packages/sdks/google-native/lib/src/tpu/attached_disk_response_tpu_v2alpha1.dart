// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A node-attached disk resource. Next ID: 8;
class const AttachedDiskResponseTpuV2alpha1({
  /// The mode in which to attach this disk. If not specified, the default is READ_WRITE mode. Only applicable to data_disks.
  required final pulumi.Input<String> mode,

  /// Specifies the full path to an existing disk. For example: "projects/my-project/zones/us-central1-c/disks/my-disk".
  required final pulumi.Input<String> sourceDisk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mode': mode, 'sourceDisk': sourceDisk};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      sourceDisk: pulumi.decodeInput(map['sourceDisk'], pulumi.decodeString),
    );
  }
}

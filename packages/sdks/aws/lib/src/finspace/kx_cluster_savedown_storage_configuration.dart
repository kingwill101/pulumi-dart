// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KxClusterSavedownStorageConfiguration({
  /// Size of temporary storage in gigabytes. Must be between 10 and 16000.
  final pulumi.Input<int?>? size,

  /// Type of writeable storage space for temporarily storing your savedown data. Valid value is `SDS01`, which represents 3000 IOPS and io2 EBS volume type.
  final pulumi.Input<String?>? type,

  /// Name of the kdb volume that you want to use as writeable save-down storage for clusters.
  final pulumi.Input<String?>? volumeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'size': ?size,
      'type': ?type,
      'volumeName': ?volumeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeInt),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      volumeName: pulumi.decodeOptionalInput(
        map['volumeName'],
        pulumi.decodeString,
      ),
    );
  }
}

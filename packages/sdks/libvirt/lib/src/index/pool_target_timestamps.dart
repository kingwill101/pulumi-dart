// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PoolTargetTimestamps({
  /// Configures the last access time for the storage pool target.
  required final pulumi.Input<String> atime,

  /// Sets the last metadata change time for the storage pool target.
  required final pulumi.Input<String> ctime,

  /// Specifies the last modification time for the storage pool target.
  required final pulumi.Input<String> mtime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'atime': atime, 'ctime': ctime, 'mtime': mtime};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      atime: pulumi.decodeInput(map['atime'], pulumi.decodeString),
      ctime: pulumi.decodeInput(map['ctime'], pulumi.decodeString),
      mtime: pulumi.decodeInput(map['mtime'], pulumi.decodeString),
    );
  }
}

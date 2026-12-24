// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetStorageBoxSnapshotsSnapshotStats({
  /// Current storage requirements of the Snapshot in bytes.
  required final pulumi.Input<int> size,

  /// Size of the compressed file system contained in the Snapshot in bytes.
  required final pulumi.Input<int> sizeFilesystem,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'size': size, 'sizeFilesystem': sizeFilesystem};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      size: pulumi.decodeInput(map['size'], pulumi.decodeInt),
      sizeFilesystem: pulumi.decodeInput(
        map['sizeFilesystem'],
        pulumi.decodeInt,
      ),
    );
  }
}

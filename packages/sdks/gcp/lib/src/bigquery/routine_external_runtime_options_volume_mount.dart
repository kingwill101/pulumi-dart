// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RoutineExternalRuntimeOptionsVolumeMount({
  /// The absolute path within the container where the volume should be
  /// mounted. For example, `/mnt/data`.
  required final pulumi.Input<String> mountPath,

  /// The absolute path of the source to be mounted. Only Google Cloud
  /// Storage buckets or folders are currently supported. For example,
  /// `gs://my-bucket` for a Cloud Storage bucket, or
  /// `gs://my-bucket/folder1/folder2` for a Cloud Storage folder.
  required final pulumi.Input<String> sourcePath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mountPath': mountPath, 'sourcePath': sourcePath};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mountPath: pulumi.decodeInput(map['mountPath'], pulumi.decodeString),
      sourcePath: pulumi.decodeInput(map['sourcePath'], pulumi.decodeString),
    );
  }
}

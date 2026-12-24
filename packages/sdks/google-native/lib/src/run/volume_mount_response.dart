// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VolumeMount describes a mounting of a Volume within a container.
class const VolumeMountResponse({
  /// Path within the container at which the volume should be mounted. Must not contain ':'.
  required final pulumi.Input<String> mountPath,

  /// The name of the volume. There must be a corresponding Volume with the same name.
  required final pulumi.Input<String> name,

  /// Sets the mount to be read-only or read-write. Not used by Cloud Run.
  required final pulumi.Input<bool> readOnly,

  /// Path within the volume from which the container's volume should be mounted. Defaults to "" (volume's root).
  required final pulumi.Input<String> subPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mountPath': mountPath,
      'name': name,
      'readOnly': readOnly,
      'subPath': subPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mountPath: pulumi.decodeInput(map['mountPath'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      readOnly: pulumi.decodeInput(map['readOnly'], pulumi.decodeBool),
      subPath: pulumi.decodeInput(map['subPath'], pulumi.decodeString),
    );
  }
}

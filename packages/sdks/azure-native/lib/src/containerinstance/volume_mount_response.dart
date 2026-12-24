// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of the volume mount.
class const VolumeMountResponse({
  /// The path within the container where the volume should be mounted. Must not contain colon (:).
  required final pulumi.Input<String> mountPath,

  /// The name of the volume mount.
  required final pulumi.Input<String> name,

  /// The flag indicating whether the volume mount is read-only.
  final pulumi.Input<bool?>? readOnly,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mountPath': mountPath,
      'name': name,
      'readOnly': ?readOnly,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mountPath: pulumi.decodeInput(map['mountPath'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
    );
  }
}

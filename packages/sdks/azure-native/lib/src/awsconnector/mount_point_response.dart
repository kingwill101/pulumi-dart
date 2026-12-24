// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of MountPoint
class const MountPointResponse({
  /// The path on the container to mount the host volume at.
  final pulumi.Input<String?>? containerPath,

  /// If this value is ``true``, the container has read-only access to the volume. If this value is ``false``, then the container can write to the volume. The default value is ``false``.
  final pulumi.Input<bool?>? readOnly,

  /// The name of the volume to mount. Must be a volume name referenced in the ``name`` parameter of task definition ``volume``.
  final pulumi.Input<String?>? sourceVolume,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerPath': ?containerPath,
      'readOnly': ?readOnly,
      'sourceVolume': ?sourceVolume,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerPath: pulumi.decodeOptionalInput(
        map['containerPath'],
        pulumi.decodeString,
      ),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      sourceVolume: pulumi.decodeOptionalInput(
        map['sourceVolume'],
        pulumi.decodeString,
      ),
    );
  }
}

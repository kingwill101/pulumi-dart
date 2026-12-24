// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_status_patch.dart';

/// VolumeMountStatus shows status of volume mounts.
class const VolumeMountStatusPatch({
  /// MountPath corresponds to the original VolumeMount.
  final pulumi.Input<String?>? mountPath,

  /// Name corresponds to the name of the original VolumeMount.
  final pulumi.Input<String?>? name,

  /// ReadOnly corresponds to the original VolumeMount.
  final pulumi.Input<bool?>? readOnly,

  /// RecursiveReadOnly must be set to Disabled, Enabled, or unspecified (for non-readonly mounts). An IfPossible value in the original VolumeMount must be translated to Disabled or Enabled, depending on the mount result.
  final pulumi.Input<String?>? recursiveReadOnly,

  /// volumeStatus represents volume-type-specific status about the mounted volume.
  final pulumi.Input<VolumeStatusPatch?>? volumeStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mountPath': ?mountPath,
      'name': ?name,
      'readOnly': ?readOnly,
      'recursiveReadOnly': ?recursiveReadOnly,
      'volumeStatus':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeStatusPatch,
            Map<String, dynamic>
          >(volumeStatus, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mountPath: pulumi.decodeOptionalInput(
        map['mountPath'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      recursiveReadOnly: pulumi.decodeOptionalInput(
        map['recursiveReadOnly'],
        pulumi.decodeString,
      ),
      volumeStatus: pulumi.decodeOptionalObjectInput(
        map['volumeStatus'],
        VolumeStatusPatch.fromMap,
      ),
    );
  }
}

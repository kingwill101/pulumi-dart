// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetJobDefinitionNodePropertyNodeRangePropertyContainerMountPoint({
  /// Path on the container where the host volume is mounted.
  required final pulumi.Input<String> containerPath,

  /// If this value is true, the container has read-only access to the volume.
  required final pulumi.Input<bool> readOnly,

  /// Name of the volume to mount.
  required final pulumi.Input<String> sourceVolume,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerPath': containerPath,
      'readOnly': readOnly,
      'sourceVolume': sourceVolume,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerPath: pulumi.decodeInput(
        map['containerPath'],
        pulumi.decodeString,
      ),
      readOnly: pulumi.decodeInput(map['readOnly'], pulumi.decodeBool),
      sourceVolume: pulumi.decodeInput(
        map['sourceVolume'],
        pulumi.decodeString,
      ),
    );
  }
}

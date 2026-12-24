// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of VolumeFrom
class const VolumeFromResponse({
  /// If this value is ``true``, the container has read-only access to the volume. If this value is ``false``, then the container can write to the volume. The default value is ``false``.
  final pulumi.Input<bool?>? readOnly,

  /// The name of another container within the same task definition to mount volumes from.
  final pulumi.Input<String?>? sourceContainer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'readOnly': ?readOnly,
      'sourceContainer': ?sourceContainer,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      sourceContainer: pulumi.decodeOptionalInput(
        map['sourceContainer'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeFrom({
  /// Whether this container has read-only access to the volumes.
  ///
  /// Default - `false`.
  final pulumi.Input<bool?>? readOnly,

  /// The name of the container from which to mount volumes.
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

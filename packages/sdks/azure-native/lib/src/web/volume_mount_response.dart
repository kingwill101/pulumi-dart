// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeMountResponse({
  /// Target path on the container where volume is mounted on
  required final pulumi.Input<String> containerMountPath,

  /// Config Data to be mounted on the volume
  final pulumi.Input<String?>? data,

  /// Boolean to specify if the mount is read only on the container
  final pulumi.Input<bool?>? readOnly,

  /// Sub path in the volume where volume is mounted from.
  required final pulumi.Input<String> volumeSubPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerMountPath': containerMountPath,
      'data': ?data,
      'readOnly': ?readOnly,
      'volumeSubPath': volumeSubPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerMountPath: pulumi.decodeInput(
        map['containerMountPath'],
        pulumi.decodeString,
      ),
      data: pulumi.decodeOptionalInput(map['data'], pulumi.decodeString),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      volumeSubPath: pulumi.decodeInput(
        map['volumeSubPath'],
        pulumi.decodeString,
      ),
    );
  }
}

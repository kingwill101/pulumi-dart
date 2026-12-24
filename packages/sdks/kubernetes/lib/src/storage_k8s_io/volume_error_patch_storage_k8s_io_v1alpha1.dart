// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VolumeError captures an error encountered during a volume operation.
class const VolumeErrorPatchStorageK8sIoV1alpha1({
  /// String detailing the error encountered during Attach or Detach operation. This string maybe logged, so it should not contain sensitive information.
  final pulumi.Input<String?>? message,

  /// Time the error was encountered.
  final pulumi.Input<String?>? time,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'message': ?message, 'time': ?time};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      time: pulumi.decodeOptionalInput(map['time'], pulumi.decodeString),
    );
  }
}

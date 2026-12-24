// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VolumeError captures an error encountered during a volume operation.
class const VolumeErrorPatch({
  /// errorCode is a numeric gRPC code representing the error encountered during Attach or Detach operations.
  ///
  /// This field requires the MutableCSINodeAllocatableCount feature gate being enabled to be set.
  final pulumi.Input<int?>? errorCode,

  /// message represents the error encountered during Attach or Detach operation. This string may be logged, so it should not contain sensitive information.
  final pulumi.Input<String?>? message,

  /// time represents the time the error was encountered.
  final pulumi.Input<String?>? time,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorCode': ?errorCode,
      'message': ?message,
      'time': ?time,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorCode: pulumi.decodeOptionalInput(map['errorCode'], pulumi.decodeInt),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      time: pulumi.decodeOptionalInput(map['time'], pulumi.decodeString),
    );
  }
}

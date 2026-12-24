// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Extended location of the resource.
class const A2ASharedDiskIRErrorDetailsResponse({
  /// The error code.
  required final pulumi.Input<String> errorCode,

  /// The error code enum.
  required final pulumi.Input<String> errorCodeEnum,

  /// The error message.
  required final pulumi.Input<String> errorMessage,

  /// The possible causes.
  required final pulumi.Input<String> possibleCauses,

  /// The recommended action.
  required final pulumi.Input<String> recommendedAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorCode': errorCode,
      'errorCodeEnum': errorCodeEnum,
      'errorMessage': errorMessage,
      'possibleCauses': possibleCauses,
      'recommendedAction': recommendedAction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorCode: pulumi.decodeInput(map['errorCode'], pulumi.decodeString),
      errorCodeEnum: pulumi.decodeInput(
        map['errorCodeEnum'],
        pulumi.decodeString,
      ),
      errorMessage: pulumi.decodeInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      possibleCauses: pulumi.decodeInput(
        map['possibleCauses'],
        pulumi.decodeString,
      ),
      recommendedAction: pulumi.decodeInput(
        map['recommendedAction'],
        pulumi.decodeString,
      ),
    );
  }
}

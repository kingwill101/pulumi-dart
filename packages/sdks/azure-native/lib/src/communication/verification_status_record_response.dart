// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A class that represents a VerificationStatus record.
class const VerificationStatusRecordResponse({
  /// Error code. This property will only be present if the status is UnableToVerify.
  required final pulumi.Input<String> errorCode,

  /// Status of the verification operation.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'errorCode': errorCode, 'status': status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorCode: pulumi.decodeInput(map['errorCode'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}

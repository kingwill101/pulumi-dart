// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A status describing the success/failure of the enablement/disablement operation.
class const OperationStatusResponse({
  /// The operation status code.
  final pulumi.Input<String?>? code,

  /// Additional information regarding the success/failure of the operation.
  final pulumi.Input<String?>? message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': ?code, 'message': ?message};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
    );
  }
}

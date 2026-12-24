// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Database instance operation error.
class const OperationErrorSqladminV1beta4({
  /// Identifies the specific error that occurred.
  final pulumi.Input<String?>? code,

  /// This is always `sql#operationError`.
  final pulumi.Input<String?>? kind,

  /// Additional information about the error encountered.
  final pulumi.Input<String?>? message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': ?code, 'kind': ?kind, 'message': ?message};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
    );
  }
}

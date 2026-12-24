// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CassandraErrorResponse({
  /// Additional information about the error.
  final pulumi.Input<String?>? additionalErrorInfo,

  /// The code of error that occurred.
  final pulumi.Input<String?>? code,

  /// The message of the error.
  final pulumi.Input<String?>? message,

  /// The target resource of the error.
  final pulumi.Input<String?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalErrorInfo': ?additionalErrorInfo,
      'code': ?code,
      'message': ?message,
      'target': ?target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalErrorInfo: pulumi.decodeOptionalInput(
        map['additionalErrorInfo'],
        pulumi.decodeString,
      ),
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
    );
  }
}

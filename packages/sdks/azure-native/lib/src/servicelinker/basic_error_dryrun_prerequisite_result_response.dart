// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The represent of basic error
class const BasicErrorDryrunPrerequisiteResultResponse({
  /// The error code.
  final pulumi.Input<String?>? code,

  /// The error message.
  final pulumi.Input<String?>? message,

  /// The type of dryrun result.
  /// Expected value is 'basicError'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': ?code, 'message': ?message, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

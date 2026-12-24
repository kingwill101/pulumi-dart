// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The detailed result of a validation or rule checking.
class const VerificationResultResponse({
  /// Message for clarification.
  final pulumi.Input<String?>? message,

  /// Indicates if the validation or rule checking is passed.
  required final pulumi.Input<String> result,

  /// The name of the verification rule.
  final pulumi.Input<String?>? verificationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'message': ?message,
      'result': result,
      'verificationName': ?verificationName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      result: pulumi.decodeInput(map['result'], pulumi.decodeString),
      verificationName: pulumi.decodeOptionalInput(
        map['verificationName'],
        pulumi.decodeString,
      ),
    );
  }
}

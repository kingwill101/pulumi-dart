// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Errors in T&C / RBAC assignment.
class const ErrorDetailsResponse({
  /// Error code.
  required final pulumi.Input<String> code,

  /// Error message.
  required final pulumi.Input<String> message,

  /// A list of recommendations to resolve the error.
  final pulumi.Input<List<String>?>? recommendations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'message': message,
      'recommendations': ?recommendations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      recommendations: pulumi.decodeOptionalInput(
        map['recommendations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

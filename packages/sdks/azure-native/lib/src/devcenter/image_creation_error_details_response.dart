// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Image creation error details
class const ImageCreationErrorDetailsResponse({
  /// An identifier for the error.
  final pulumi.Input<String?>? code,

  /// A message describing the error.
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

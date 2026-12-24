// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PrivateConnectionError({
  /// A list of messages that carry the error details.
  final pulumi.Input<Map<String, String>?>? details,

  /// A message containing more information about the error that occurred.
  final pulumi.Input<String?>? message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'details': ?details, 'message': ?message};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeOptionalInput(
        map['details'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
    );
  }
}

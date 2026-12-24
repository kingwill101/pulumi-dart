// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of the resource
class const ResourceOperationalStatusResponse({
  /// Reason for state.
  final pulumi.Input<String?>? message,

  /// state of the resource
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'message': ?message, 'state': state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}

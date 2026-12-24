// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Violation information.
class const ViolationResponse({
  /// Error message.
  required final pulumi.Input<String> errorMessage,

  /// Id of the item that violates tenant configuration.
  required final pulumi.Input<String> id,

  /// Id of the user who owns violated item.
  required final pulumi.Input<String> userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorMessage': errorMessage,
      'id': id,
      'userId': userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorMessage: pulumi.decodeInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
    );
  }
}

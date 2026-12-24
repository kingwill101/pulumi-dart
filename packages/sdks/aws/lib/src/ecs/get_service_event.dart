// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceEvent({
  /// Time when task set was created (RFC3339 format)
  required final pulumi.Input<String> createdAt,

  /// Task set ID
  required final pulumi.Input<String> id,

  /// Event message
  required final pulumi.Input<String> message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'id': id,
      'message': message,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetUserGroupMembersMember({
  /// The contact email address of the user.
  required final pulumi.Input<String> email,

  /// Account member identifier.
  required final pulumi.Input<String> id,

  /// The member's status in the account.
  /// Available values: "accepted", "pending".
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'email': email, 'id': id, 'status': status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}

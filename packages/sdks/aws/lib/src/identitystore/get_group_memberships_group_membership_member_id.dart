// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetGroupMembershipsGroupMembershipMemberId({
  /// User identifier of the group member.
  required final pulumi.Input<String> userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'userId': userId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(userId: pulumi.decodeInput(map['userId'], pulumi.decodeString));
  }
}

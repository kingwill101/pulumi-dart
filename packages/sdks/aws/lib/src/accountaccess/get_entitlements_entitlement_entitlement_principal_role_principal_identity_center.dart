// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEntitlementsEntitlementEntitlementPrincipalRolePrincipalIdentityCenter({
  /// IAM Identity Center group ID.
  required final pulumi.Input<String> groupId,

  /// IAM Identity Center user ID.
  required final pulumi.Input<String> userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groupId': groupId, 'userId': userId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeString),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
    );
  }
}

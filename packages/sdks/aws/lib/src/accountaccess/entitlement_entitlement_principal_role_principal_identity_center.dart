// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EntitlementEntitlementPrincipalRolePrincipalIdentityCenter({
  /// IAM Identity Center group ID.
  final pulumi.Input<String?>? groupId,

  /// IAM Identity Center user ID.
  final pulumi.Input<String?>? userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groupId': ?groupId, 'userId': ?userId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupId: pulumi.decodeOptionalInput(map['groupId'], pulumi.decodeString),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
    );
  }
}

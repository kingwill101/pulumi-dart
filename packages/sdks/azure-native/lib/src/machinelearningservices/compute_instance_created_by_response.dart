// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes information on user who created this ComputeInstance.
class const ComputeInstanceCreatedByResponse({
  /// Uniquely identifies the user within his/her organization.
  required final pulumi.Input<String> userId,

  /// Name of the user.
  required final pulumi.Input<String> userName,

  /// Uniquely identifies user' Azure Active Directory organization.
  required final pulumi.Input<String> userOrgId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'userId': userId,
      'userName': userName,
      'userOrgId': userOrgId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
      userOrgId: pulumi.decodeInput(map['userOrgId'], pulumi.decodeString),
    );
  }
}

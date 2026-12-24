// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEntitlementPrivilegedAccessGcpIamAccessRoleBinding({
  /// The expression field of the IAM condition to be associated with the role. If specified, a user with an active grant for this entitlement would be able to access the resource only if this condition evaluates to true for their request.
  /// https://cloud.google.com/iam/docs/conditions-overview#attributes.
  required final pulumi.Input<String> conditionExpression,

  /// Output Only. The ID corresponding to this role binding in the policy binding. This will be unique within an entitlement across time. Gets re-generated each time the entitlement is updated.
  required final pulumi.Input<String> id,

  /// IAM role to be granted. https://cloud.google.com/iam/docs/roles-overview.
  required final pulumi.Input<String> role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditionExpression': conditionExpression,
      'id': id,
      'role': role,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionExpression: pulumi.decodeInput(
        map['conditionExpression'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
    );
  }
}

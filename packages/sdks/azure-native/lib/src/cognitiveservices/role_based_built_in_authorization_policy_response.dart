// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Built-in role-based authorization policy.
class const RoleBasedBuiltInAuthorizationPolicyResponse({
  /// Authorization scheme type.
  /// Expected value is 'Default'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(type: pulumi.decodeInput(map['type'], pulumi.decodeString));
  }
}

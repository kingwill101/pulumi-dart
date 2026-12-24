// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// RBACRoleBindingLifecycleState describes the state of a RbacRoleBinding resource.
class const RBACRoleBindingLifecycleStateResponseGkehubV1alpha({
  /// The current state of the rbacrolebinding resource.
  required final pulumi.Input<String> code,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': code};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(code: pulumi.decodeInput(map['code'], pulumi.decodeString));
  }
}

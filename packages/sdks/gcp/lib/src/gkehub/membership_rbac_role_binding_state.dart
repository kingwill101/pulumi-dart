// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MembershipRbacRoleBindingState({
  /// (Output)
  /// Code describes the state of a RBAC Role Binding resource.
  final pulumi.Input<String?>? code,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': ?code};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
    );
  }
}

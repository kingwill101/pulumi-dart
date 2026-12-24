// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MembershipRbacRoleBindingRole({
  /// PredefinedRole is an ENUM representation of the default Kubernetes Roles
  /// Possible values are: `UNKNOWN`, `ADMIN`, `EDIT`, `VIEW`, `ANTHOS_SUPPORT`.
  required final pulumi.Input<String> predefinedRole,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'predefinedRole': predefinedRole};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      predefinedRole: pulumi.decodeInput(
        map['predefinedRole'],
        pulumi.decodeString,
      ),
    );
  }
}

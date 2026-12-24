// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScopeRbacRoleBindingRole({
  /// CustomRole is the custom Kubernetes ClusterRole to be used. The custom role format must be allowlisted in the rbacrolebindingactuation feature and RFC 1123 compliant.
  final pulumi.Input<String?>? customRole,

  /// PredefinedRole is an ENUM representation of the default Kubernetes Roles
  /// Possible values are: `UNKNOWN`, `ADMIN`, `EDIT`, `VIEW`.
  final pulumi.Input<String?>? predefinedRole,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customRole': ?customRole,
      'predefinedRole': ?predefinedRole,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customRole: pulumi.decodeOptionalInput(
        map['customRole'],
        pulumi.decodeString,
      ),
      predefinedRole: pulumi.decodeOptionalInput(
        map['predefinedRole'],
        pulumi.decodeString,
      ),
    );
  }
}

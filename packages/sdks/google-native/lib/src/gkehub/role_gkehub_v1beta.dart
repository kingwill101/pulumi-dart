// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'role_predefined_role_gkehub_v1beta.dart';

/// Role is the type for Kubernetes roles
class const RoleGkehubV1beta({
  /// predefined_role is the Kubernetes default role to use
  final pulumi.Input<RolePredefinedRoleGkehubV1beta?>? predefinedRole,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'predefinedRole':
          ?pulumi.Input.mapOptionalInputValue<
            RolePredefinedRoleGkehubV1beta,
            String
          >(predefinedRole, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      predefinedRole: pulumi.decodeEnumOptionalInput(
        map['predefinedRole'],
        RolePredefinedRoleGkehubV1beta.fromValue,
      ),
    );
  }
}

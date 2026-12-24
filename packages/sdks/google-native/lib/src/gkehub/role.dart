// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'role_predefined_role.dart';

/// Role is the type for Kubernetes roles
class const Role({
  /// predefined_role is the Kubernetes default role to use
  final pulumi.Input<RolePredefinedRole?>? predefinedRole,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'predefinedRole':
          ?pulumi.Input.mapOptionalInputValue<RolePredefinedRole, String>(
            predefinedRole,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      predefinedRole: pulumi.decodeEnumOptionalInput(
        map['predefinedRole'],
        RolePredefinedRole.fromValue,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_role_response.dart';

/// Mapping of user object ID to role assignments.
class const UserRoleAssignmentResponse({
  /// A map of roles to assign to the parent user.
  final pulumi.Input<Map<String, EnvironmentRoleResponse>?>? roles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'roles':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, EnvironmentRoleResponse>,
            Map<String, Map<String, dynamic>>
          >(
            roles,
            (value) =>
                pulumi.Input.encodeMapValues<
                  EnvironmentRoleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      roles: pulumi.decodeOptionalInput(
        map['roles'],
        (value) =>
            pulumi.decodeObjectMap(value, EnvironmentRoleResponse.fromMap),
      ),
    );
  }
}

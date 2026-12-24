// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_role_response.dart';

/// The role definition assigned to the environment creator on backing resources.
class const ProjectEnvironmentTypeUpdatePropertiesResponseCreatorRoleAssignment({
  /// A map of roles to assign to the environment creator.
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

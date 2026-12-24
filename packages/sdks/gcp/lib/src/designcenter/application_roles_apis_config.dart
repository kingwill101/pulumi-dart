// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_roles_apis_config_api.dart';
import 'application_roles_apis_config_role.dart';

class const ApplicationRolesApisConfig({
  /// APIs that must be enabled in this project before the application is
  /// deployed, in the form of `*.googleapis.com`.
  /// Structure is documented below.
  final pulumi.Input<List<ApplicationRolesApisConfigApi>?>? apis,

  /// The project ID to which these configurations apply.
  required final pulumi.Input<String> projectId,

  /// IAM roles that the deployment service account needs to deploy the
  /// application within this project.
  /// Structure is documented below.
  final pulumi.Input<List<ApplicationRolesApisConfigRole>?>? roles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apis':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationRolesApisConfigApi>,
            List<Map<String, dynamic>>
          >(
            apis,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationRolesApisConfigApi,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'projectId': projectId,
      'roles':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationRolesApisConfigRole>,
            List<Map<String, dynamic>>
          >(
            roles,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationRolesApisConfigRole,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apis: pulumi.decodeOptionalInput(
        map['apis'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationRolesApisConfigApi.fromMap,
        ),
      ),
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
      roles: pulumi.decodeOptionalInput(
        map['roles'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationRolesApisConfigRole.fromMap,
        ),
      ),
    );
  }
}

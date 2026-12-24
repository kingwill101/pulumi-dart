// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_app_role_assignment_app_role_assignment_args_doc}
/// The set of arguments for AppRoleAssignment.
/// {@endtemplate}
/// {@macro pulumi_index_app_role_assignment_app_role_assignment_args_doc}
class const AppRoleAssignmentArgs({
  /// The ID of the app role to be assigned, or the default role ID `00000000-0000-0000-0000-000000000000`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> appRoleId,

  /// The object ID of the user, group or service principal to be assigned this app role. Supported object types are Users, Groups or Service Principals. Changing this forces a new resource to be created.
  required final pulumi.Input<String> principalObjectId,

  /// The object ID of the service principal representing the resource. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceObjectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appRoleId': appRoleId,
      'principalObjectId': principalObjectId,
      'resourceObjectId': resourceObjectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appRoleId: pulumi.decodeInput(map['appRoleId'], pulumi.decodeString),
      principalObjectId: pulumi.decodeInput(
        map['principalObjectId'],
        pulumi.decodeString,
      ),
      resourceObjectId: pulumi.decodeInput(
        map['resourceObjectId'],
        pulumi.decodeString,
      ),
    );
  }
}

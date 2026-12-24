// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_team_role_assignment_args_doc}
/// The set of arguments for TeamRoleAssignment.
/// {@endtemplate}
/// {@macro pulumi_index_team_role_assignment_args_doc}
class const TeamRoleAssignmentArgs({
  /// The Pulumi Cloud organization name.
  required final pulumi.Input<String> organizationName,

  /// The ID of the custom role to assign.
  required final pulumi.Input<String> roleId,

  /// The team name.
  required final pulumi.Input<String> teamName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organizationName': organizationName,
      'roleId': roleId,
      'teamName': teamName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organizationName: pulumi.decodeInput(
        map['organizationName'],
        pulumi.decodeString,
      ),
      roleId: pulumi.decodeInput(map['roleId'], pulumi.decodeString),
      teamName: pulumi.decodeInput(map['teamName'], pulumi.decodeString),
    );
  }
}

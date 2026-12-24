// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'team_stack_permission_scope.dart';

/// {@template pulumi_index_team_stack_permission_args_doc}
/// The set of arguments for TeamStackPermission.
/// {@endtemplate}
/// {@macro pulumi_index_team_stack_permission_args_doc}
class const TeamStackPermissionArgs({
  /// The organization or the personal account name of the stack.
  required final pulumi.Input<String> organization,

  /// Sets the permission level that this team will be granted to the stack.
  required final pulumi.Input<TeamStackPermissionScope> permission,

  /// The project name for this stack.
  required final pulumi.Input<String> project,

  /// The name of the stack that the team will be granted permissions to.
  required final pulumi.Input<String> stack,

  /// The name of the team to grant this stack permissions to. This is not the display name.
  required final pulumi.Input<String> team,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organization': organization,
      'permission': pulumi.Input.mapInputValue<TeamStackPermissionScope, int>(
        permission,
        (value) => value.wireValue,
      ),
      'project': project,
      'stack': stack,
      'team': team,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
      permission: pulumi.decodeEnumInput(
        map['permission'],
        TeamStackPermissionScope.fromValue,
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      stack: pulumi.decodeInput(map['stack'], pulumi.decodeString),
      team: pulumi.decodeInput(map['team'], pulumi.decodeString),
    );
  }
}

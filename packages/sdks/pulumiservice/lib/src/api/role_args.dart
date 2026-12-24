// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_teams_role_args_doc}
/// The set of arguments for Role.
/// {@endtemplate}
/// {@macro pulumi_api_teams_role_args_doc}
class const RoleArgs({
  /// The organization name
  required final pulumi.Input<String> orgName,

  /// The role identifier
  required final pulumi.Input<String> roleID,

  /// The team name
  required final pulumi.Input<String> teamName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'orgName': orgName,
      'roleID': roleID,
      'teamName': teamName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      roleID: pulumi.decodeInput(map['roleID'], pulumi.decodeString),
      teamName: pulumi.decodeInput(map['teamName'], pulumi.decodeString),
    );
  }
}

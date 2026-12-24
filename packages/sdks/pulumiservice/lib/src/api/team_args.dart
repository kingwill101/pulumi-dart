// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_teams_team_args_doc}
/// The set of arguments for Team.
/// {@endtemplate}
/// {@macro pulumi_api_teams_team_args_doc}
class const TeamArgs({
  /// The description
  required final pulumi.Input<String> description,

  /// The display name
  required final pulumi.Input<String> displayName,

  /// The name
  required final pulumi.Input<String> name,

  /// The organization name
  required final pulumi.Input<String> orgName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'displayName': displayName,
      'name': name,
      'orgName': orgName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
    );
  }
}

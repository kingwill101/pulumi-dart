// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_team_args_doc}
/// The set of arguments for Team.
/// {@endtemplate}
/// {@macro pulumi_index_team_args_doc}
class const TeamArgs({
  /// Optional. Team description.
  final pulumi.Input<String?>? description,

  /// Optional. Team display name.
  final pulumi.Input<String?>? displayName,

  /// The GitHub ID of the team to mirror. Must be in the same GitHub organization that the Pulumi org is backed by. Required for "github" teams.
  final pulumi.Input<double?>? githubTeamId,

  /// The Pulumi Cloud usernames of the team's members.
  /// Pulumi Cloud adds the user who creates the team as a member, usually the owner of the access token that runs `pulumi up`.
  /// For a "pulumi" team, the provider removes that user right after creating the team unless they are listed here. A creator who isn't an organization admin then loses the rights of a team member, such as managing the team.
  final pulumi.Input<List<String>?>? members,

  /// The team's name, up to 100 characters. Only letters, digits, hyphens, underscores and periods are allowed. If omitted, Pulumi generates a name from the resource's logical name plus a random suffix, or follows the stack's [autonaming configuration](https://www.pulumi.com/docs/iac/concepts/resources/names/#autonaming). Characters that aren't allowed in the logical name are replaced with hyphens. Only "pulumi" teams are auto-named.
  final pulumi.Input<String?>? name,

  /// The name of the Pulumi organization the team belongs to.
  required final pulumi.Input<String> organizationName,

  /// The type of team. Must be either `pulumi` or `github`.
  required final pulumi.Input<String> teamType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'githubTeamId': ?githubTeamId,
      'members': ?members,
      'name': ?name,
      'organizationName': organizationName,
      'teamType': teamType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      githubTeamId: pulumi.decodeOptionalInput(
        map['githubTeamId'],
        pulumi.decodeNumber,
      ),
      members: pulumi.decodeOptionalInput(
        map['members'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationName: pulumi.decodeInput(
        map['organizationName'],
        pulumi.decodeString,
      ),
      teamType: pulumi.decodeInput(map['teamType'], pulumi.decodeString),
    );
  }
}

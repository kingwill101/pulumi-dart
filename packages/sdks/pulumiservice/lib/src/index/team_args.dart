// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_team_args_doc}
/// The set of arguments for Team.
/// {@endtemplate}
/// {@macro pulumi_index_team_args_doc}
class TeamArgs {
  /// Optional. Team description.
  final pulumi.Input<String?>? description;
  /// Optional. Team display name.
  final pulumi.Input<String?>? displayName;
  /// The GitHub ID of the team to mirror. Must be in the same GitHub organization that the Pulumi org is backed by. Required for "github" teams.
  final pulumi.Input<double?>? githubTeamId;
  /// The Pulumi Cloud usernames of the team's members.
  /// Pulumi Cloud adds the user who creates the team as a member, usually the owner of the access token that runs `pulumi up`.
  /// For a "pulumi" team, the provider removes that user right after creating the team unless they are listed here. A creator who isn't an organization admin then loses the rights of a team member, such as managing the team.
  final pulumi.Input<List<String>?>? members;
  /// The team's name, up to 100 characters. Only letters, digits, hyphens, underscores and periods are allowed. If omitted, Pulumi generates a name from the resource's logical name plus a random suffix, or follows the stack's [autonaming configuration](https://www.pulumi.com/docs/iac/concepts/resources/names/#autonaming). Characters that aren't allowed in the logical name are replaced with hyphens. Only "pulumi" teams are auto-named.
  final pulumi.Input<String?>? name;
  /// The name of the Pulumi organization the team belongs to.
  final pulumi.Input<String> organizationName;
  /// The type of team. Must be either `pulumi` or `github`.
  final pulumi.Input<String> teamType;

  /// Creates a new [TeamArgs].
  /// [description] Optional. Team description.
  /// [displayName] Optional. Team display name.
  /// [githubTeamId] The GitHub ID of the team to mirror. Must be in the same GitHub organization that the Pulumi org is backed by. Required for "github" teams.
  /// [members] The Pulumi Cloud usernames of the team's members.
  /// [name] The team's name, up to 100 characters. Only letters, digits, hyphens, underscores and periods are allowed. If omitted, Pulumi generates a name from the resource's logical name plus a random suffix, or follows the stack's [autonaming configuration](https://www.pulumi.com/docs/iac/concepts/resources/names/#autonaming). Characters that aren't allowed in the logical name are replaced with hyphens. Only "pulumi" teams are auto-named.
  /// [organizationName] The name of the Pulumi organization the team belongs to.
  /// [teamType] The type of team. Must be either `pulumi` or `github`.
  const TeamArgs({
    this.description,
    this.displayName,
    this.githubTeamId,
    this.members,
    this.name,
    required this.organizationName,
    required this.teamType,
  });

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

  factory TeamArgs.fromMap(Map<String, dynamic> map) {
    return TeamArgs(
      description: (() { final guardedValue = map['description']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      displayName: (() { final guardedValue = map['displayName']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      githubTeamId: (() { final guardedValue = map['githubTeamId']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as num).toDouble()); })(),
      members: (() { final guardedValue = map['members']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      organizationName: pulumi.Input.fromValue(map['organizationName'] as String),
      teamType: pulumi.Input.fromValue(map['teamType'] as String),
    );
  }
}

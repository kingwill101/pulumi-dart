import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_auth_team_auth_team_args_doc}
/// The set of arguments for AuthTeam.
/// {@endtemplate}
/// {@macro pulumi_index_auth_team_auth_team_args_doc}
class const AuthTeamArgs({
  /// The team ID. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? authTeamId,

  /// The team name.
  final pulumi.Input<String?>? name,

  /// The team's preferences, shared by every member, as a JSON-encoded object. Use jsonencode to write it and jsondecode to read it. When omitted, Terraform leaves the preferences as they are and reports what the server holds. Setting it replaces the whole object. Appwrite does not accept an empty object, so preferences cannot be cleared once set: "{}" is rejected at plan time for a team that has preferences.
  final pulumi.Input<String?>? prefs,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// Roles for new team members. Defaults to ["owner"].
  final pulumi.Input<List<String>?>? roles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authTeamId': ?authTeamId,
      'name': ?name,
      'prefs': ?prefs,
      'projectId': ?projectId,
      'roles': ?roles,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authTeamId: pulumi.decodeOptionalInput(
        map['authTeamId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      prefs: pulumi.decodeOptionalInput(map['prefs'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      roles: pulumi.decodeOptionalInput(
        map['roles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

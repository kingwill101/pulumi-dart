import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AuthTeam resources.
class const AuthTeamState({
  /// The team ID. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? authTeamId,

  /// The team creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The team name.
  final pulumi.Input<String?>? name,

  /// The team's preferences, shared by every member, as a JSON-encoded object. Use jsonencode to write it and jsondecode to read it. When omitted, Terraform leaves the preferences as they are and reports what the server holds. Setting it replaces the whole object. Appwrite does not accept an empty object, so preferences cannot be cleared once set: "{}" is rejected at plan time for a team that has preferences.
  final pulumi.Input<String?>? prefs,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// Roles for new team members. Defaults to ["owner"].
  final pulumi.Input<List<String>?>? roles,

  /// The team last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authTeamId': ?authTeamId,
      'createdAt': ?createdAt,
      'name': ?name,
      'prefs': ?prefs,
      'projectId': ?projectId,
      'roles': ?roles,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authTeamId: pulumi.decodeOptionalInput(
        map['authTeamId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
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
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}

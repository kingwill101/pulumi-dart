import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_auth_team_installation_auth_team_installation_args_doc}
/// The set of arguments for AuthTeamInstallation.
/// {@endtemplate}
/// {@macro pulumi_index_auth_team_installation_auth_team_installation_args_doc}
class const AuthTeamInstallationArgs({
  /// The ID of the app to install. Appwrite reports a disabled app as not found. Changing this forces a new resource to be created.
  required final pulumi.Input<String> appId,

  /// Authorization details granted to the app with the installation, as a JSON array of objects that each have a string `type` and fields the app defines, up to 16384 characters. Use jsonencode to build it. Changing it updates the installation in place, which also grants the scopes the app now asks for and revokes the app's access tokens for the team. Defaults to none.
  final pulumi.Input<String?>? authorizationDetails,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The ID of the project team to install the app on. Changing this forces a new resource to be created.
  required final pulumi.Input<String> teamId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'authorizationDetails': ?authorizationDetails,
      'projectId': ?projectId,
      'teamId': teamId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      authorizationDetails: pulumi.decodeOptionalInput(
        map['authorizationDetails'],
        pulumi.decodeString,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      teamId: pulumi.decodeInput(map['teamId'], pulumi.decodeString),
    );
  }
}

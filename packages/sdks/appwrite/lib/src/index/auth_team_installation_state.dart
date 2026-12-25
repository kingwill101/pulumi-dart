import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AuthTeamInstallation resources.
class const AuthTeamInstallationState({
  /// The ID of the app to install. Appwrite reports a disabled app as not found. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? appId,

  /// Authorization details granted to the app with the installation, as a JSON array of objects that each have a string `type` and fields the app defines, up to 16384 characters. Use jsonencode to build it. Changing it updates the installation in place, which also grants the scopes the app now asks for and revokes the app's access tokens for the team. Defaults to none.
  final pulumi.Input<String?>? authorizationDetails,

  /// The installation creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The scopes granted to the app: those its installationScopes held when the installation was created or last updated.
  final pulumi.Input<List<String>?>? scopes,

  /// The ID of the project team to install the app on. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? teamId,

  /// The installation last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': ?appId,
      'authorizationDetails': ?authorizationDetails,
      'createdAt': ?createdAt,
      'projectId': ?projectId,
      'scopes': ?scopes,
      'teamId': ?teamId,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeOptionalInput(map['appId'], pulumi.decodeString),
      authorizationDetails: pulumi.decodeOptionalInput(
        map['authorizationDetails'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      teamId: pulumi.decodeOptionalInput(map['teamId'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}

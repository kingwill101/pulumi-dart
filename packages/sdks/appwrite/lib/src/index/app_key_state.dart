import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AppKey resources.
class const AppKeyState({
  /// The ID of the app the key belongs to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? appId,

  /// The key creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The last six characters of the secret, to tell keys apart without revealing them.
  final pulumi.Input<String?>? hint,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The key's secret. Appwrite returns it to a project key with the apps.write scope, so it is filled in on import too; with apps.read alone, the value already in state is kept.
  final pulumi.Input<String?>? secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': ?appId,
      'createdAt': ?createdAt,
      'hint': ?hint,
      'projectId': ?projectId,
      'secret': ?secret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeOptionalInput(map['appId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      hint: pulumi.decodeOptionalInput(map['hint'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeString),
    );
  }
}

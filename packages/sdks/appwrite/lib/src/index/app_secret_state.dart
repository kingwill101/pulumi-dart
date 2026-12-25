import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AppSecret resources.
class const AppSecretState({
  /// The ID of the app the secret belongs to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? appId,

  /// The secret creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The last six characters of the secret, to tell secrets apart without revealing them.
  final pulumi.Input<String?>? hint,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The client secret. Appwrite shows it only when it is created, so it is empty for a secret that was imported.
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

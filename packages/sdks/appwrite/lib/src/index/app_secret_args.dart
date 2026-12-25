import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_app_secret_app_secret_args_doc}
/// The set of arguments for AppSecret.
/// {@endtemplate}
/// {@macro pulumi_index_app_secret_app_secret_args_doc}
class const AppSecretArgs({
  /// The ID of the app the secret belongs to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> appId,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'appId': appId, 'projectId': ?projectId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_secretsmanager_get_secret_version_get_secret_version_args_doc}
/// Arguments for getSecretVersion.
/// {@endtemplate}
/// {@macro pulumi_secretsmanager_get_secret_version_get_secret_version_args_doc}
class const GetSecretVersionArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Secret containing the version that you want to retrieve. You can specify either the ARN or the friendly name of the secret.
  required final pulumi.Input<String> secretId,

  /// Unique identifier of the version of the secret that you want to retrieve. Overrides `versionStage`.
  final pulumi.Input<String?>? versionId,

  /// Secret version that you want to retrieve by the staging label attached to the version. Defaults to `AWSCURRENT`.
  final pulumi.Input<String?>? versionStage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'secretId': secretId,
      'versionId': ?versionId,
      'versionStage': ?versionStage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      secretId: pulumi.decodeInput(map['secretId'], pulumi.decodeString),
      versionId: pulumi.decodeOptionalInput(
        map['versionId'],
        pulumi.decodeString,
      ),
      versionStage: pulumi.decodeOptionalInput(
        map['versionStage'],
        pulumi.decodeString,
      ),
    );
  }
}

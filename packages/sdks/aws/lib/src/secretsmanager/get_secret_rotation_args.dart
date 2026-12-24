// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_secretsmanager_get_secret_rotation_get_secret_rotation_args_doc}
/// Arguments for getSecretRotation.
/// {@endtemplate}
/// {@macro pulumi_secretsmanager_get_secret_rotation_get_secret_rotation_args_doc}
class const GetSecretRotationArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Secret containing the version that you want to retrieve. You can specify either the ARN or the friendly name of the secret.
  required final pulumi.Input<String> secretId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'region': ?region, 'secretId': secretId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      secretId: pulumi.decodeInput(map['secretId'], pulumi.decodeString),
    );
  }
}

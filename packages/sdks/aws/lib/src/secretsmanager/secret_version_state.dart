// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SecretVersion resources.
class const SecretVersionState({
  /// (**Deprecated**) ARN of the secret. Use `secretArn` instead.
  final pulumi.Input<String?>? arn,

  /// Whether a write-only secret string value is set.
  final pulumi.Input<bool?>? hasSecretStringWo,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the secret.
  final pulumi.Input<String?>? secretArn,

  /// Binary data that you want to encrypt and store in this version of the secret. This is required if `secretString` or `secretStringWo` is not set. Needs to be encoded to base64.
  final pulumi.Input<String?>? secretBinary,

  /// Secret to which you want to add a new version. You can specify either the ARN or the friendly name of the secret. The secret must already exist.
  final pulumi.Input<String?>? secretId,

  /// Text data that you want to encrypt and store in this version of the secret. This is required if `secretBinary` or `secretStringWo` is not set.
  final pulumi.Input<String?>? secretString,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// Text data that you want to encrypt and store in this version of the secret. This is required if `secretBinary` or `secretString` is not set. If set, requires `secretStringWoVersion` to be set.
  final pulumi.Input<String?>? secretStringWo,

  /// Required when `secretStringWo` is set. Changing this value triggers an update to `secretStringWo`.
  final pulumi.Input<int?>? secretStringWoVersion,

  /// Unique identifier of the version of the secret.
  final pulumi.Input<String?>? versionId,

  /// List of staging labels that are attached to this version of the secret. A staging label must be unique to a single version of the secret. If you specify a staging label that's already associated with a different version of the same secret then that staging label is automatically removed from the other version and attached to this version. If you do not specify a value, then AWS Secrets Manager automatically moves the staging label `AWSCURRENT` to this new version on creation.
  ///
  /// &gt; **NOTE:** If `versionStages` is configured, you must include the `AWSCURRENT` staging label if this secret version is the only version or if the label is currently present on this secret version, otherwise this provider will show a perpetual difference.
  final pulumi.Input<List<String>?>? versionStages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'hasSecretStringWo': ?hasSecretStringWo,
      'region': ?region,
      'secretArn': ?secretArn,
      'secretBinary': ?secretBinary,
      'secretId': ?secretId,
      'secretString': ?secretString,
      'secretStringWo': ?secretStringWo,
      'secretStringWoVersion': ?secretStringWoVersion,
      'versionId': ?versionId,
      'versionStages': ?versionStages,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      hasSecretStringWo: pulumi.decodeOptionalInput(
        map['hasSecretStringWo'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      secretArn: pulumi.decodeOptionalInput(
        map['secretArn'],
        pulumi.decodeString,
      ),
      secretBinary: pulumi.decodeOptionalInput(
        map['secretBinary'],
        pulumi.decodeString,
      ),
      secretId: pulumi.decodeOptionalInput(
        map['secretId'],
        pulumi.decodeString,
      ),
      secretString: pulumi.decodeOptionalInput(
        map['secretString'],
        pulumi.decodeString,
      ),
      secretStringWo: pulumi.decodeOptionalInput(
        map['secretStringWo'],
        pulumi.decodeString,
      ),
      secretStringWoVersion: pulumi.decodeOptionalInput(
        map['secretStringWoVersion'],
        pulumi.decodeInt,
      ),
      versionId: pulumi.decodeOptionalInput(
        map['versionId'],
        pulumi.decodeString,
      ),
      versionStages: pulumi.decodeOptionalInput(
        map['versionStages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

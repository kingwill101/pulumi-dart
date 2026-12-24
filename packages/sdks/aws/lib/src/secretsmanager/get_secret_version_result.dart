// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSecretVersion.
class const GetSecretVersionResult({
  /// (**Deprecated**) ARN of the secret. Use `secretArn` instead.
  final String? arn,

  /// Created date of the secret in UTC.
  final String? createdDate,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,

  /// ARN of the secret.
  final String? secretArn,

  /// Decrypted part of the protected secret information that was originally provided as a binary.
  final String? secretBinary,
  final String? secretId,

  /// Decrypted part of the protected secret information that was originally provided as a string.
  final String? secretString,
  final String? versionId,
  final String? versionStage,

  /// List of staging labels attached to this version of the secret.
  final List<String>? versionStages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdDate': ?createdDate,
      'id': ?id,
      'region': ?region,
      'secretArn': ?secretArn,
      'secretBinary': ?secretBinary,
      'secretId': ?secretId,
      'secretString': ?secretString,
      'versionId': ?versionId,
      'versionStage': ?versionStage,
      'versionStages': ?versionStages,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      secretArn: pulumi.decodeOptional(map['secretArn'], pulumi.decodeString),
      secretBinary: pulumi.decodeOptional(
        map['secretBinary'],
        pulumi.decodeString,
      ),
      secretId: pulumi.decodeOptional(map['secretId'], pulumi.decodeString),
      secretString: pulumi.decodeOptional(
        map['secretString'],
        pulumi.decodeString,
      ),
      versionId: pulumi.decodeOptional(map['versionId'], pulumi.decodeString),
      versionStage: pulumi.decodeOptional(
        map['versionStage'],
        pulumi.decodeString,
      ),
      versionStages: pulumi.decodeOptional(
        map['versionStages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

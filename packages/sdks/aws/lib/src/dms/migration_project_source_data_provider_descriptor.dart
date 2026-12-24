// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MigrationProjectSourceDataProviderDescriptor({
  /// ARN of the data provider.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> dataProviderArn,

  /// Name of the source data provider.
  final pulumi.Input<String?>? dataProviderName,

  /// ARN of the IAM role used to access AWS Secrets Manager.
  final pulumi.Input<String?>? secretsManagerAccessRoleArn,

  /// Identifier of the Secrets Manager secret used to store access credentials for the data provider.
  final pulumi.Input<String?>? secretsManagerSecretId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataProviderArn': dataProviderArn,
      'dataProviderName': ?dataProviderName,
      'secretsManagerAccessRoleArn': ?secretsManagerAccessRoleArn,
      'secretsManagerSecretId': ?secretsManagerSecretId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataProviderArn: pulumi.decodeInput(
        map['dataProviderArn'],
        pulumi.decodeString,
      ),
      dataProviderName: pulumi.decodeOptionalInput(
        map['dataProviderName'],
        pulumi.decodeString,
      ),
      secretsManagerAccessRoleArn: pulumi.decodeOptionalInput(
        map['secretsManagerAccessRoleArn'],
        pulumi.decodeString,
      ),
      secretsManagerSecretId: pulumi.decodeOptionalInput(
        map['secretsManagerSecretId'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataProviderSettingsOracleSettings({
  /// Address of the Oracle Automatic Storage Management (ASM) server used with Binary Reader. See [Oracle change data capture configuration](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Source.Oracle.html#CHAP_Source.Oracle.CDC.Configuration).
  final pulumi.Input<String?>? asmServer,

  /// ARN of the DMS certificate used for the SSL connection.
  final pulumi.Input<String?>? certificateArn,

  /// Database name on the Oracle data provider.
  final pulumi.Input<String?>? databaseName,

  /// Port of the Oracle server. Valid values are between `1` and `65535`.
  final pulumi.Input<int?>? port,

  /// ARN of the IAM role used to access the S3 bucket containing the user-defined schema.
  final pulumi.Input<String?>? s3AccessRoleArn,

  /// S3 path containing the user-defined schema.
  final pulumi.Input<String?>? s3Path,

  /// ARN of the IAM role that grants access to the Secrets Manager secret containing Oracle ASM connection details.
  final pulumi.Input<String?>? secretsManagerOracleAsmAccessRoleArn,

  /// Identifier of the Secrets Manager secret containing Oracle ASM connection details. Required when the data provider uses an Oracle ASM server.
  final pulumi.Input<String?>? secretsManagerOracleAsmSecretId,

  /// ARN of the IAM role that grants access to the Secrets Manager secret containing the transparent data encryption (TDE) password.
  final pulumi.Input<String?>? secretsManagerSecurityDbEncryptionAccessRoleArn,

  /// Identifier of the Secrets Manager secret containing the TDE password used by Binary Reader to access encrypted Oracle redo logs.
  final pulumi.Input<String?>? secretsManagerSecurityDbEncryptionSecretId,

  /// Hostname of the Oracle server.
  final pulumi.Input<String?>? serverName,

  /// SSL mode for the connection. Valid values: `none`, `require`, `verify-ca`, and `verify-full`. Defaults to `none`.
  final pulumi.Input<String?>? sslMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asmServer': ?asmServer,
      'certificateArn': ?certificateArn,
      'databaseName': ?databaseName,
      'port': ?port,
      's3AccessRoleArn': ?s3AccessRoleArn,
      's3Path': ?s3Path,
      'secretsManagerOracleAsmAccessRoleArn':
          ?secretsManagerOracleAsmAccessRoleArn,
      'secretsManagerOracleAsmSecretId': ?secretsManagerOracleAsmSecretId,
      'secretsManagerSecurityDbEncryptionAccessRoleArn':
          ?secretsManagerSecurityDbEncryptionAccessRoleArn,
      'secretsManagerSecurityDbEncryptionSecretId':
          ?secretsManagerSecurityDbEncryptionSecretId,
      'serverName': ?serverName,
      'sslMode': ?sslMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asmServer: pulumi.decodeOptionalInput(
        map['asmServer'],
        pulumi.decodeString,
      ),
      certificateArn: pulumi.decodeOptionalInput(
        map['certificateArn'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      s3AccessRoleArn: pulumi.decodeOptionalInput(
        map['s3AccessRoleArn'],
        pulumi.decodeString,
      ),
      s3Path: pulumi.decodeOptionalInput(map['s3Path'], pulumi.decodeString),
      secretsManagerOracleAsmAccessRoleArn: pulumi.decodeOptionalInput(
        map['secretsManagerOracleAsmAccessRoleArn'],
        pulumi.decodeString,
      ),
      secretsManagerOracleAsmSecretId: pulumi.decodeOptionalInput(
        map['secretsManagerOracleAsmSecretId'],
        pulumi.decodeString,
      ),
      secretsManagerSecurityDbEncryptionAccessRoleArn: pulumi
          .decodeOptionalInput(
            map['secretsManagerSecurityDbEncryptionAccessRoleArn'],
            pulumi.decodeString,
          ),
      secretsManagerSecurityDbEncryptionSecretId: pulumi.decodeOptionalInput(
        map['secretsManagerSecurityDbEncryptionSecretId'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeOptionalInput(
        map['serverName'],
        pulumi.decodeString,
      ),
      sslMode: pulumi.decodeOptionalInput(map['sslMode'], pulumi.decodeString),
    );
  }
}

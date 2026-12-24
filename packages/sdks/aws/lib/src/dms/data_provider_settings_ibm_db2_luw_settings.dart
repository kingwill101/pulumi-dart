// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataProviderSettingsIbmDb2LuwSettings({
  /// ARN of the DMS certificate used for the SSL connection.
  final pulumi.Input<String?>? certificateArn,

  /// Database name on the IBM DB2 LUW data provider.
  final pulumi.Input<String?>? databaseName,

  /// Integer identifying the encryption algorithm for the connection. When omitted, AWS uses its default behavior.
  final pulumi.Input<int?>? encryptionAlgorithm,

  /// Port of the IBM DB2 LUW server. Valid values are between `1` and `65535`.
  final pulumi.Input<int?>? port,

  /// ARN of the IAM role used to access the S3 bucket containing the user-defined schema.
  final pulumi.Input<String?>? s3AccessRoleArn,

  /// S3 path containing the user-defined schema.
  final pulumi.Input<String?>? s3Path,

  /// Integer identifying the authentication mechanism for the connection. When omitted, AWS uses its default behavior.
  final pulumi.Input<int?>? securityMechanism,

  /// Hostname of the IBM DB2 LUW server.
  final pulumi.Input<String?>? serverName,

  /// SSL mode for the connection. Valid values: `none` and `verify-ca`. Defaults to `none`.
  final pulumi.Input<String?>? sslMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateArn': ?certificateArn,
      'databaseName': ?databaseName,
      'encryptionAlgorithm': ?encryptionAlgorithm,
      'port': ?port,
      's3AccessRoleArn': ?s3AccessRoleArn,
      's3Path': ?s3Path,
      'securityMechanism': ?securityMechanism,
      'serverName': ?serverName,
      'sslMode': ?sslMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateArn: pulumi.decodeOptionalInput(
        map['certificateArn'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      encryptionAlgorithm: pulumi.decodeOptionalInput(
        map['encryptionAlgorithm'],
        pulumi.decodeInt,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      s3AccessRoleArn: pulumi.decodeOptionalInput(
        map['s3AccessRoleArn'],
        pulumi.decodeString,
      ),
      s3Path: pulumi.decodeOptionalInput(map['s3Path'], pulumi.decodeString),
      securityMechanism: pulumi.decodeOptionalInput(
        map['securityMechanism'],
        pulumi.decodeInt,
      ),
      serverName: pulumi.decodeOptionalInput(
        map['serverName'],
        pulumi.decodeString,
      ),
      sslMode: pulumi.decodeOptionalInput(map['sslMode'], pulumi.decodeString),
    );
  }
}

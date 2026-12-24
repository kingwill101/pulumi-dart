// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataProviderSettingsMicrosoftSqlServerSettings({
  /// ARN of the DMS certificate used for the SSL connection.
  final pulumi.Input<String?>? certificateArn,

  /// Database name on the Microsoft SQL Server data provider.
  final pulumi.Input<String?>? databaseName,

  /// Port of the Microsoft SQL Server instance. Valid values are between `1` and `65535`.
  final pulumi.Input<int?>? port,

  /// ARN of the IAM role used to access the S3 bucket containing the user-defined schema.
  final pulumi.Input<String?>? s3AccessRoleArn,

  /// S3 path containing the user-defined schema.
  final pulumi.Input<String?>? s3Path,

  /// Hostname of the Microsoft SQL Server instance.
  final pulumi.Input<String?>? serverName,

  /// SSL mode for the connection. Valid values: `none`, `require`, `verify-ca`, and `verify-full`. Defaults to `none`.
  final pulumi.Input<String?>? sslMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateArn': ?certificateArn,
      'databaseName': ?databaseName,
      'port': ?port,
      's3AccessRoleArn': ?s3AccessRoleArn,
      's3Path': ?s3Path,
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
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      s3AccessRoleArn: pulumi.decodeOptionalInput(
        map['s3AccessRoleArn'],
        pulumi.decodeString,
      ),
      s3Path: pulumi.decodeOptionalInput(map['s3Path'], pulumi.decodeString),
      serverName: pulumi.decodeOptionalInput(
        map['serverName'],
        pulumi.decodeString,
      ),
      sslMode: pulumi.decodeOptionalInput(map['sslMode'], pulumi.decodeString),
    );
  }
}

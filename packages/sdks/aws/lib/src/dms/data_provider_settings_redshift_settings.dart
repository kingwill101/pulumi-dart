// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataProviderSettingsRedshiftSettings({
  /// Database name on the Amazon Redshift data provider.
  final pulumi.Input<String?>? databaseName,

  /// Port of the Amazon Redshift server. Valid values are between `1` and `65535`.
  final pulumi.Input<int?>? port,

  /// ARN of the IAM role used to access the S3 bucket containing the user-defined schema.
  final pulumi.Input<String?>? s3AccessRoleArn,

  /// S3 path containing the user-defined schema.
  final pulumi.Input<String?>? s3Path,

  /// Hostname of the Amazon Redshift server.
  final pulumi.Input<String?>? serverName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': ?databaseName,
      'port': ?port,
      's3AccessRoleArn': ?s3AccessRoleArn,
      's3Path': ?s3Path,
      'serverName': ?serverName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
    );
  }
}

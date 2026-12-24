// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesRedshift({
  /// Name of the Amazon S3 bucket associated with Snowflake.
  required final pulumi.Input<String> bucketName,

  /// Bucket path that refers to the Amazon S3 bucket associated with Snowflake.
  final pulumi.Input<String?>? bucketPrefix,

  /// Unique ID that's assigned to an Amazon Redshift cluster.
  final pulumi.Input<String?>? clusterIdentifier,

  /// ARN of the IAM role that permits AppFlow to access the database through Data API.
  final pulumi.Input<String?>? dataApiRoleArn,

  /// Name of an Amazon Redshift database.
  final pulumi.Input<String?>? databaseName,

  /// JDBC URL of the Amazon Redshift cluster.
  final pulumi.Input<String?>? databaseUrl,

  /// ARN of the IAM role.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': bucketName,
      'bucketPrefix': ?bucketPrefix,
      'clusterIdentifier': ?clusterIdentifier,
      'dataApiRoleArn': ?dataApiRoleArn,
      'databaseName': ?databaseName,
      'databaseUrl': ?databaseUrl,
      'roleArn': roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      bucketPrefix: pulumi.decodeOptionalInput(
        map['bucketPrefix'],
        pulumi.decodeString,
      ),
      clusterIdentifier: pulumi.decodeOptionalInput(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      dataApiRoleArn: pulumi.decodeOptionalInput(
        map['dataApiRoleArn'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      databaseUrl: pulumi.decodeOptionalInput(
        map['databaseUrl'],
        pulumi.decodeString,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}

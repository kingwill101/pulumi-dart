// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aws_database_migration_service_replication_instance_properties.dart';

/// Definition of DatabaseMigrationServiceReplicationInstance
class const DatabaseMigrationServiceReplicationInstanceProperties({
  /// Amazon Resource Name (ARN)
  final pulumi.Input<String?>? arn,

  /// AWS Account ID
  final pulumi.Input<String?>? awsAccountId,

  /// AWS Properties
  final pulumi.Input<AwsDatabaseMigrationServiceReplicationInstanceProperties?>?
  awsProperties,

  /// AWS Region
  final pulumi.Input<String?>? awsRegion,

  /// AWS Source Schema
  final pulumi.Input<String?>? awsSourceSchema,

  /// AWS Tags
  final pulumi.Input<Map<String, String>?>? awsTags,

  /// Public Cloud Connectors Resource ID
  final pulumi.Input<String?>? publicCloudConnectorsResourceId,

  /// Public Cloud Resource Name
  final pulumi.Input<String?>? publicCloudResourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'awsAccountId': ?awsAccountId,
      'awsProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AwsDatabaseMigrationServiceReplicationInstanceProperties,
            Map<String, dynamic>
          >(awsProperties, (value) => value.toMap()),
      'awsRegion': ?awsRegion,
      'awsSourceSchema': ?awsSourceSchema,
      'awsTags': ?awsTags,
      'publicCloudConnectorsResourceId': ?publicCloudConnectorsResourceId,
      'publicCloudResourceName': ?publicCloudResourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      awsProperties: pulumi.decodeOptionalObjectInput(
        map['awsProperties'],
        AwsDatabaseMigrationServiceReplicationInstanceProperties.fromMap,
      ),
      awsRegion: pulumi.decodeOptionalInput(
        map['awsRegion'],
        pulumi.decodeString,
      ),
      awsSourceSchema: pulumi.decodeOptionalInput(
        map['awsSourceSchema'],
        pulumi.decodeString,
      ),
      awsTags: pulumi.decodeOptionalInput(
        map['awsTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      publicCloudConnectorsResourceId: pulumi.decodeOptionalInput(
        map['publicCloudConnectorsResourceId'],
        pulumi.decodeString,
      ),
      publicCloudResourceName: pulumi.decodeOptionalInput(
        map['publicCloudResourceName'],
        pulumi.decodeString,
      ),
    );
  }
}

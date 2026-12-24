// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'db_backup_timeouts.dart';

/// Input properties used for looking up and filtering DbBackup resources.
class const DbBackupState({
  /// Allocated storage of the resource at the time of backup, in GiB.
  final pulumi.Input<int?>? allocatedStorage,

  /// ARN of the backup.
  final pulumi.Input<String?>? arn,

  /// Time when the backup was created, in RFC3339 format.
  final pulumi.Input<String?>? createdAt,

  /// DB instance type of the resource at the time of backup.
  final pulumi.Input<String?>? dbInstanceType,

  /// Identifier of the DB parameter group associated with the backup.
  final pulumi.Input<String?>? dbParameterGroupId,

  /// ID of the DB instance or DB cluster to back up.
  final pulumi.Input<String?>? dbResourceId,

  /// Storage type of the resource at the time of backup.
  final pulumi.Input<String?>? dbStorageType,

  /// Deployment type of the resource that the backup was created from.
  final pulumi.Input<String?>? deploymentType,

  /// Engine type of the resource that the backup was created from.
  final pulumi.Input<String?>? engineType,

  /// Date after which the backup will be automatically deleted.
  final pulumi.Input<String?>? expiresAfter,

  /// Failover mode of the resource at the time of backup.
  final pulumi.Input<String?>? failoverMode,

  /// ARN of the Secrets Manager secret containing the InfluxDB auth parameters.
  final pulumi.Input<String?>? influxAuthParametersSecretArn,

  /// AWS KMS key ARN used for encryption of the resource at the time of backup. When the source resource uses a customer managed key, the backup uses the same key.
  final pulumi.Input<String?>? kmsKeyId,

  /// Name of the backup. Must be unique within the account and Region.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Network type of the resource at the time of backup.
  final pulumi.Input<String?>? networkType,

  /// Port number of the resource at the time of backup.
  final pulumi.Input<int?>? port,

  /// Whether the resource was publicly accessible at the time of backup.
  final pulumi.Input<bool?>? publiclyAccessible,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Number of days to retain the backup. Valid values are `1` to `3650`.
  final pulumi.Input<int?>? retentionDays,

  /// Current status of the backup.
  final pulumi.Input<String?>? status,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<DbBackupTimeouts?>? timeouts,

  /// Type of backup. For an on-demand backup this is `ON_DEMAND`.
  final pulumi.Input<String?>? type,

  /// VPC security group IDs associated with the resource at the time of backup.
  final pulumi.Input<List<String>?>? vpcSecurityGroupIds,

  /// VPC subnet IDs associated with the resource at the time of backup.
  final pulumi.Input<List<String>?>? vpcSubnetIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedStorage': ?allocatedStorage,
      'arn': ?arn,
      'createdAt': ?createdAt,
      'dbInstanceType': ?dbInstanceType,
      'dbParameterGroupId': ?dbParameterGroupId,
      'dbResourceId': ?dbResourceId,
      'dbStorageType': ?dbStorageType,
      'deploymentType': ?deploymentType,
      'engineType': ?engineType,
      'expiresAfter': ?expiresAfter,
      'failoverMode': ?failoverMode,
      'influxAuthParametersSecretArn': ?influxAuthParametersSecretArn,
      'kmsKeyId': ?kmsKeyId,
      'name': ?name,
      'networkType': ?networkType,
      'port': ?port,
      'publiclyAccessible': ?publiclyAccessible,
      'region': ?region,
      'retentionDays': ?retentionDays,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            DbBackupTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'type': ?type,
      'vpcSecurityGroupIds': ?vpcSecurityGroupIds,
      'vpcSubnetIds': ?vpcSubnetIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedStorage: pulumi.decodeOptionalInput(
        map['allocatedStorage'],
        pulumi.decodeInt,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      dbInstanceType: pulumi.decodeOptionalInput(
        map['dbInstanceType'],
        pulumi.decodeString,
      ),
      dbParameterGroupId: pulumi.decodeOptionalInput(
        map['dbParameterGroupId'],
        pulumi.decodeString,
      ),
      dbResourceId: pulumi.decodeOptionalInput(
        map['dbResourceId'],
        pulumi.decodeString,
      ),
      dbStorageType: pulumi.decodeOptionalInput(
        map['dbStorageType'],
        pulumi.decodeString,
      ),
      deploymentType: pulumi.decodeOptionalInput(
        map['deploymentType'],
        pulumi.decodeString,
      ),
      engineType: pulumi.decodeOptionalInput(
        map['engineType'],
        pulumi.decodeString,
      ),
      expiresAfter: pulumi.decodeOptionalInput(
        map['expiresAfter'],
        pulumi.decodeString,
      ),
      failoverMode: pulumi.decodeOptionalInput(
        map['failoverMode'],
        pulumi.decodeString,
      ),
      influxAuthParametersSecretArn: pulumi.decodeOptionalInput(
        map['influxAuthParametersSecretArn'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkType: pulumi.decodeOptionalInput(
        map['networkType'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      publiclyAccessible: pulumi.decodeOptionalInput(
        map['publiclyAccessible'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      retentionDays: pulumi.decodeOptionalInput(
        map['retentionDays'],
        pulumi.decodeInt,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        DbBackupTimeouts.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      vpcSecurityGroupIds: pulumi.decodeOptionalInput(
        map['vpcSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcSubnetIds: pulumi.decodeOptionalInput(
        map['vpcSubnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'db_backup_timeouts.dart';

/// Input properties used for looking up and filtering DbBackup resources.
class DbBackupState {
  /// Allocated storage of the resource at the time of backup, in GiB.
  final pulumi.Input<int?>? allocatedStorage;
  /// ARN of the backup.
  final pulumi.Input<String?>? arn;
  /// Time when the backup was created, in RFC3339 format.
  final pulumi.Input<String?>? createdAt;
  /// DB instance type of the resource at the time of backup.
  final pulumi.Input<String?>? dbInstanceType;
  /// Identifier of the DB parameter group associated with the backup.
  final pulumi.Input<String?>? dbParameterGroupId;
  /// ID of the DB instance or DB cluster to back up.
  final pulumi.Input<String?>? dbResourceId;
  /// Storage type of the resource at the time of backup.
  final pulumi.Input<String?>? dbStorageType;
  /// Deployment type of the resource that the backup was created from.
  final pulumi.Input<String?>? deploymentType;
  /// Engine type of the resource that the backup was created from.
  final pulumi.Input<String?>? engineType;
  /// Date after which the backup will be automatically deleted.
  final pulumi.Input<String?>? expiresAfter;
  /// Failover mode of the resource at the time of backup.
  final pulumi.Input<String?>? failoverMode;
  /// ARN of the Secrets Manager secret containing the InfluxDB auth parameters.
  final pulumi.Input<String?>? influxAuthParametersSecretArn;
  /// AWS KMS key ARN used for encryption of the resource at the time of backup. When the source resource uses a customer managed key, the backup uses the same key.
  final pulumi.Input<String?>? kmsKeyId;
  /// Name of the backup. Must be unique within the account and Region.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name;
  /// Network type of the resource at the time of backup.
  final pulumi.Input<String?>? networkType;
  /// Port number of the resource at the time of backup.
  final pulumi.Input<int?>? port;
  /// Whether the resource was publicly accessible at the time of backup.
  final pulumi.Input<bool?>? publiclyAccessible;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region;
  /// Number of days to retain the backup. Valid values are `1` to `3650`.
  final pulumi.Input<int?>? retentionDays;
  /// Current status of the backup.
  final pulumi.Input<String?>? status;
  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags;
  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll;
  final pulumi.Input<DbBackupTimeouts?>? timeouts;
  /// Type of backup. For an on-demand backup this is `ON_DEMAND`.
  final pulumi.Input<String?>? type;
  /// VPC security group IDs associated with the resource at the time of backup.
  final pulumi.Input<List<String>?>? vpcSecurityGroupIds;
  /// VPC subnet IDs associated with the resource at the time of backup.
  final pulumi.Input<List<String>?>? vpcSubnetIds;

  /// Creates a new [DbBackupState].
  /// [allocatedStorage] Allocated storage of the resource at the time of backup, in GiB.
  /// [arn] ARN of the backup.
  /// [createdAt] Time when the backup was created, in RFC3339 format.
  /// [dbInstanceType] DB instance type of the resource at the time of backup.
  /// [dbParameterGroupId] Identifier of the DB parameter group associated with the backup.
  /// [dbResourceId] ID of the DB instance or DB cluster to back up.
  /// [dbStorageType] Storage type of the resource at the time of backup.
  /// [deploymentType] Deployment type of the resource that the backup was created from.
  /// [engineType] Engine type of the resource that the backup was created from.
  /// [expiresAfter] Date after which the backup will be automatically deleted.
  /// [failoverMode] Failover mode of the resource at the time of backup.
  /// [influxAuthParametersSecretArn] ARN of the Secrets Manager secret containing the InfluxDB auth parameters.
  /// [kmsKeyId] AWS KMS key ARN used for encryption of the resource at the time of backup. When the source resource uses a customer managed key, the backup uses the same key.
  /// [name] Name of the backup. Must be unique within the account and Region.
  /// [networkType] Network type of the resource at the time of backup.
  /// [port] Port number of the resource at the time of backup.
  /// [publiclyAccessible] Whether the resource was publicly accessible at the time of backup.
  /// [region] Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  /// [retentionDays] Number of days to retain the backup. Valid values are `1` to `3650`.
  /// [status] Current status of the backup.
  /// [tags] Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  /// [tagsAll] Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  /// [timeouts] Optional.
  /// [type] Type of backup. For an on-demand backup this is `ON_DEMAND`.
  /// [vpcSecurityGroupIds] VPC security group IDs associated with the resource at the time of backup.
  /// [vpcSubnetIds] VPC subnet IDs associated with the resource at the time of backup.
  const DbBackupState({
    this.allocatedStorage,
    this.arn,
    this.createdAt,
    this.dbInstanceType,
    this.dbParameterGroupId,
    this.dbResourceId,
    this.dbStorageType,
    this.deploymentType,
    this.engineType,
    this.expiresAfter,
    this.failoverMode,
    this.influxAuthParametersSecretArn,
    this.kmsKeyId,
    this.name,
    this.networkType,
    this.port,
    this.publiclyAccessible,
    this.region,
    this.retentionDays,
    this.status,
    this.tags,
    this.tagsAll,
    this.timeouts,
    this.type,
    this.vpcSecurityGroupIds,
    this.vpcSubnetIds,
  });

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
      'timeouts': ?pulumi.Input.mapOptionalInputValue<DbBackupTimeouts, Map<String, dynamic>>(timeouts, (value) => value.toMap()),
      'type': ?type,
      'vpcSecurityGroupIds': ?vpcSecurityGroupIds,
      'vpcSubnetIds': ?vpcSubnetIds,
    };
  }

  factory DbBackupState.fromMap(Map<String, dynamic> map) {
    return DbBackupState(
      allocatedStorage: (() { final guardedValue = map['allocatedStorage']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      arn: (() { final guardedValue = map['arn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      createdAt: (() { final guardedValue = map['createdAt']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      dbInstanceType: (() { final guardedValue = map['dbInstanceType']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      dbParameterGroupId: (() { final guardedValue = map['dbParameterGroupId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      dbResourceId: (() { final guardedValue = map['dbResourceId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      dbStorageType: (() { final guardedValue = map['dbStorageType']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      deploymentType: (() { final guardedValue = map['deploymentType']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      engineType: (() { final guardedValue = map['engineType']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      expiresAfter: (() { final guardedValue = map['expiresAfter']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      failoverMode: (() { final guardedValue = map['failoverMode']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      influxAuthParametersSecretArn: (() { final guardedValue = map['influxAuthParametersSecretArn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      kmsKeyId: (() { final guardedValue = map['kmsKeyId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      networkType: (() { final guardedValue = map['networkType']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      port: (() { final guardedValue = map['port']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      publiclyAccessible: (() { final guardedValue = map['publiclyAccessible']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      retentionDays: (() { final guardedValue = map['retentionDays']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      status: (() { final guardedValue = map['status']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tags: (() { final guardedValue = map['tags']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      tagsAll: (() { final guardedValue = map['tagsAll']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      timeouts: (() { final guardedValue = map['timeouts']; if (guardedValue == null) return null; return pulumi.Input.fromValue(DbBackupTimeouts.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      type: (() { final guardedValue = map['type']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      vpcSecurityGroupIds: (() { final guardedValue = map['vpcSecurityGroupIds']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      vpcSubnetIds: (() { final guardedValue = map['vpcSubnetIds']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
    );
  }
}

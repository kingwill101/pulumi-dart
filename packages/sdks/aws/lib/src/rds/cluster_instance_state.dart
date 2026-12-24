// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'engine_type.dart';

/// Input properties used for looking up and filtering ClusterInstance resources.
class const ClusterInstanceState({
  /// Whether any database modifications are applied immediately, or during the next maintenance window. Default is `false`.
  final pulumi.Input<bool?>? applyImmediately,

  /// ARN of cluster instance
  final pulumi.Input<String?>? arn,

  /// Whether minor engine upgrades will be applied automatically to the DB instance during the maintenance window. Default `true`.
  final pulumi.Input<bool?>? autoMinorVersionUpgrade,

  /// EC2 Availability Zone that the DB instance is created in. See [docs](https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_CreateDBInstance.html) about the details.
  final pulumi.Input<String?>? availabilityZone,

  /// Identifier of the CA certificate for the DB instance.
  final pulumi.Input<String?>? caCertIdentifier,

  /// Identifier of the `aws.rds.Cluster` in which to launch this instance.
  final pulumi.Input<String?>? clusterIdentifier,

  /// Whether to copy all of the user-defined tags from the DB instance to snapshots of the DB instance. Default `false`.
  final pulumi.Input<bool?>? copyTagsToSnapshot,

  /// Instance profile associated with the underlying Amazon EC2 instance of an RDS Custom DB instance.
  final pulumi.Input<String?>? customIamInstanceProfile,

  /// Name of the DB parameter group to associate with this instance.
  final pulumi.Input<String?>? dbParameterGroupName,

  /// DB subnet group to associate with this DB instance. The default behavior varies depending on whether `dbSubnetGroupName` is specified. Please refer to official [AWS documentation](https://docs.aws.amazon.com/cli/latest/reference/rds/create-db-instance.html) to understand how `dbSubnetGroupName` and `publiclyAccessible` parameters affect DB instance behaviour. **NOTE:** This must match the `dbSubnetGroupName` of the attached `aws.rds.Cluster`.
  final pulumi.Input<String?>? dbSubnetGroupName,

  /// Region-unique, immutable identifier for the DB instance.
  final pulumi.Input<String?>? dbiResourceId,

  /// DNS address for this instance. May not be writable
  final pulumi.Input<String?>? endpoint,

  /// Name of the database engine to be used for the RDS cluster instance. Valid Values: `aurora-mysql`, `aurora-postgresql`, `mysql`, `postgres`. (Note that `mysql` and `postgres` are Multi-AZ RDS clusters).
  final pulumi.Input<EngineType?>? engine,

  /// Database engine version. Please note that to upgrade the `engineVersion` of the instance, it must be done on the `aws.rds.Cluster` `engineVersion`. Trying to upgrade in `aws.rds.ClusterInstance` will not update the `engineVersion`.
  final pulumi.Input<String?>? engineVersion,

  /// Database engine version
  final pulumi.Input<String?>? engineVersionActual,

  /// Forces an instance to be destroyed when a part of a read replica cluster. **Note:** will promote the read replica to a standalone cluster before instance deletion.
  final pulumi.Input<bool?>? forceDestroy,

  /// Identifier for the RDS instance, if omitted, Pulumi will assign a random, unique identifier.
  final pulumi.Input<String?>? identifier,

  /// Creates a unique identifier beginning with the specified prefix. Conflicts with `identifier`.
  final pulumi.Input<String?>? identifierPrefix,

  /// Instance class to use. For details on CPU and memory, see [Scaling Aurora DB Instances](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Aurora.Managing.html). Aurora uses `db.*` instance classes/types. Please see [AWS Documentation](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Concepts.DBInstanceClass.html) for currently available instance classes and complete details. For Aurora Serverless v2 use `db.serverless`.
  final pulumi.Input<dynamic>? instanceClass,

  /// ARN for the KMS encryption key if one is set to the cluster.
  final pulumi.Input<String?>? kmsKeyId,

  /// Interval, in seconds, between points when Enhanced Monitoring metrics are collected for the DB instance. To disable collecting Enhanced Monitoring metrics, specify 0. The default is 0. Valid Values: 0, 1, 5, 10, 15, 30, 60.
  final pulumi.Input<int?>? monitoringInterval,

  /// ARN for the IAM role that permits RDS to send enhanced monitoring metrics to CloudWatch Logs. You can find more information on the [AWS Documentation](http://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Monitoring.html) what IAM permissions are needed to allow Enhanced Monitoring for RDS Instances.
  final pulumi.Input<String?>? monitoringRoleArn,

  /// Network type of the DB instance.
  final pulumi.Input<String?>? networkType,

  /// Whether Performance Insights is enabled. **NOTE:** When Performance Insights is configured at the cluster level through `aws.rds.Cluster`, this argument cannot be set to a value that conflicts with the cluster's configuration.
  final pulumi.Input<bool?>? performanceInsightsEnabled,

  /// ARN for the KMS key to encrypt Performance Insights data. When specifying `performanceInsightsKmsKeyId`, `performanceInsightsEnabled` needs to be set to true.
  final pulumi.Input<String?>? performanceInsightsKmsKeyId,

  /// Amount of time in days to retain Performance Insights data. Valid values are `7`, `731` (2 years) or a multiple of `31`. When specifying `performanceInsightsRetentionPeriod`, `performanceInsightsEnabled` needs to be set to true. Defaults to '7'.
  final pulumi.Input<int?>? performanceInsightsRetentionPeriod,

  /// Database port
  final pulumi.Input<int?>? port,

  /// Daily time range during which automated backups are created if automated backups are enabled. Eg: "04:00-09:00". **NOTE:** If `preferredBackupWindow` is set at the cluster level, this argument **must** be omitted.
  final pulumi.Input<String?>? preferredBackupWindow,

  /// Window to perform maintenance in. Syntax: "ddd:hh24:mi-ddd:hh24:mi". Eg: "Mon:00:00-Mon:03:00".
  final pulumi.Input<String?>? preferredMaintenanceWindow,

  /// Default 0. Failover Priority setting on instance level. The reader who has lower tier has higher priority to get promoted to writer.
  final pulumi.Input<int?>? promotionTier,

  /// Bool to control if instance is publicly accessible. Default `false`. See the documentation on [Creating DB Instances](https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_CreateDBInstance.html) for more details on controlling this property.
  final pulumi.Input<bool?>? publiclyAccessible,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether the DB cluster is encrypted.
  final pulumi.Input<bool?>? storageEncrypted,

  /// Map of tags to assign to the instance. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Set of RDS event categories (for example `failure`, `maintenance`) to check for after create and update operations. If set, the provider describes RDS events reported for this instance during the operation and surfaces a warning diagnostic, with the RDS event message, for each one found in these categories. Has no effect if unset; see [DescribeEvents](https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_DescribeEvents.html) and the `aws.rds.getEvents` data source for the source of these events. Requires the `rds:DescribeEvents` IAM permission when set.
  final pulumi.Input<List<String>?>? warningEventCategories,

  /// Boolean indicating if this instance is writable. `False` indicates this instance is a read replica.
  final pulumi.Input<bool?>? writer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyImmediately': ?applyImmediately,
      'arn': ?arn,
      'autoMinorVersionUpgrade': ?autoMinorVersionUpgrade,
      'availabilityZone': ?availabilityZone,
      'caCertIdentifier': ?caCertIdentifier,
      'clusterIdentifier': ?clusterIdentifier,
      'copyTagsToSnapshot': ?copyTagsToSnapshot,
      'customIamInstanceProfile': ?customIamInstanceProfile,
      'dbParameterGroupName': ?dbParameterGroupName,
      'dbSubnetGroupName': ?dbSubnetGroupName,
      'dbiResourceId': ?dbiResourceId,
      'endpoint': ?endpoint,
      'engine': ?pulumi.Input.mapOptionalInputValue<EngineType, String>(
        engine,
        (value) => value.wireValue,
      ),
      'engineVersion': ?engineVersion,
      'engineVersionActual': ?engineVersionActual,
      'forceDestroy': ?forceDestroy,
      'identifier': ?identifier,
      'identifierPrefix': ?identifierPrefix,
      'instanceClass': ?instanceClass,
      'kmsKeyId': ?kmsKeyId,
      'monitoringInterval': ?monitoringInterval,
      'monitoringRoleArn': ?monitoringRoleArn,
      'networkType': ?networkType,
      'performanceInsightsEnabled': ?performanceInsightsEnabled,
      'performanceInsightsKmsKeyId': ?performanceInsightsKmsKeyId,
      'performanceInsightsRetentionPeriod': ?performanceInsightsRetentionPeriod,
      'port': ?port,
      'preferredBackupWindow': ?preferredBackupWindow,
      'preferredMaintenanceWindow': ?preferredMaintenanceWindow,
      'promotionTier': ?promotionTier,
      'publiclyAccessible': ?publiclyAccessible,
      'region': ?region,
      'storageEncrypted': ?storageEncrypted,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'warningEventCategories': ?warningEventCategories,
      'writer': ?writer,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyImmediately: pulumi.decodeOptionalInput(
        map['applyImmediately'],
        pulumi.decodeBool,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      autoMinorVersionUpgrade: pulumi.decodeOptionalInput(
        map['autoMinorVersionUpgrade'],
        pulumi.decodeBool,
      ),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      caCertIdentifier: pulumi.decodeOptionalInput(
        map['caCertIdentifier'],
        pulumi.decodeString,
      ),
      clusterIdentifier: pulumi.decodeOptionalInput(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      copyTagsToSnapshot: pulumi.decodeOptionalInput(
        map['copyTagsToSnapshot'],
        pulumi.decodeBool,
      ),
      customIamInstanceProfile: pulumi.decodeOptionalInput(
        map['customIamInstanceProfile'],
        pulumi.decodeString,
      ),
      dbParameterGroupName: pulumi.decodeOptionalInput(
        map['dbParameterGroupName'],
        pulumi.decodeString,
      ),
      dbSubnetGroupName: pulumi.decodeOptionalInput(
        map['dbSubnetGroupName'],
        pulumi.decodeString,
      ),
      dbiResourceId: pulumi.decodeOptionalInput(
        map['dbiResourceId'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      engine: pulumi.decodeEnumOptionalInput(
        map['engine'],
        EngineType.fromValue,
      ),
      engineVersion: pulumi.decodeOptionalInput(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      engineVersionActual: pulumi.decodeOptionalInput(
        map['engineVersionActual'],
        pulumi.decodeString,
      ),
      forceDestroy: pulumi.decodeOptionalInput(
        map['forceDestroy'],
        pulumi.decodeBool,
      ),
      identifier: pulumi.decodeOptionalInput(
        map['identifier'],
        pulumi.decodeString,
      ),
      identifierPrefix: pulumi.decodeOptionalInput(
        map['identifierPrefix'],
        pulumi.decodeString,
      ),
      instanceClass: pulumi.decodeOptionalInput(
        map['instanceClass'],
        (value) => value,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      monitoringInterval: pulumi.decodeOptionalInput(
        map['monitoringInterval'],
        pulumi.decodeInt,
      ),
      monitoringRoleArn: pulumi.decodeOptionalInput(
        map['monitoringRoleArn'],
        pulumi.decodeString,
      ),
      networkType: pulumi.decodeOptionalInput(
        map['networkType'],
        pulumi.decodeString,
      ),
      performanceInsightsEnabled: pulumi.decodeOptionalInput(
        map['performanceInsightsEnabled'],
        pulumi.decodeBool,
      ),
      performanceInsightsKmsKeyId: pulumi.decodeOptionalInput(
        map['performanceInsightsKmsKeyId'],
        pulumi.decodeString,
      ),
      performanceInsightsRetentionPeriod: pulumi.decodeOptionalInput(
        map['performanceInsightsRetentionPeriod'],
        pulumi.decodeInt,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      preferredBackupWindow: pulumi.decodeOptionalInput(
        map['preferredBackupWindow'],
        pulumi.decodeString,
      ),
      preferredMaintenanceWindow: pulumi.decodeOptionalInput(
        map['preferredMaintenanceWindow'],
        pulumi.decodeString,
      ),
      promotionTier: pulumi.decodeOptionalInput(
        map['promotionTier'],
        pulumi.decodeInt,
      ),
      publiclyAccessible: pulumi.decodeOptionalInput(
        map['publiclyAccessible'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      storageEncrypted: pulumi.decodeOptionalInput(
        map['storageEncrypted'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      warningEventCategories: pulumi.decodeOptionalInput(
        map['warningEventCategories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      writer: pulumi.decodeOptionalInput(map['writer'], pulumi.decodeBool),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ClusterInstance resources.
class const ClusterInstanceState({
  /// Whether any database modifications are applied immediately, or during the next maintenance window. Default is`false`.
  final pulumi.Input<bool?>? applyImmediately,

  /// ARN of cluster instance
  final pulumi.Input<String?>? arn,

  /// Parameter does not apply to Amazon DocumentDB. Amazon DocumentDB does not perform minor version upgrades regardless of the value set (see [docs](https://docs.aws.amazon.com/documentdb/latest/developerguide/API_DBInstance.html)). Default `true`.
  final pulumi.Input<bool?>? autoMinorVersionUpgrade,

  /// EC2 Availability Zone that the DB instance is created in. See [docs](https://docs.aws.amazon.com/documentdb/latest/developerguide/API_CreateDBInstance.html) about the details.
  final pulumi.Input<String?>? availabilityZone,

  /// Identifier of the certificate authority (CA) certificate for the DB instance.
  final pulumi.Input<String?>? caCertIdentifier,

  /// Whether to restart the DB instance when rotating its SSL/TLS certificate. By default, AWS restarts the DB instance when you rotate your SSL/TLS certificate. The certificate is not updated until the DB instance is restarted. Set to `false` only if you are not using SSL/TLS to connect to the DB instance.
  final pulumi.Input<String?>? certificateRotationRestart,

  /// Identifier of the `aws.docdb.Cluster` in which to launch this instance.
  final pulumi.Input<String?>? clusterIdentifier,

  /// Copy all DB instance `tags` to snapshots. Default is `false`.
  final pulumi.Input<bool?>? copyTagsToSnapshot,

  /// DB subnet group to associate with this DB instance.
  final pulumi.Input<String?>? dbSubnetGroupName,

  /// Region-unique, immutable identifier for the DB instance.
  final pulumi.Input<String?>? dbiResourceId,

  /// Value that indicates whether to enable Performance Insights for the DB Instance. Default `false`. See [docs] (https://docs.aws.amazon.com/documentdb/latest/developerguide/performance-insights.html) about the details.
  final pulumi.Input<bool?>? enablePerformanceInsights,

  /// DNS address for this instance. May not be writable
  final pulumi.Input<String?>? endpoint,

  /// Name of the database engine to be used for the DocumentDB instance. Defaults to `docdb`. Valid Values: `docdb`.
  final pulumi.Input<String?>? engine,

  /// Database engine version
  final pulumi.Input<String?>? engineVersion,

  /// The identifier for the DocumentDB instance, if omitted, the provider will assign a random, unique identifier.
  final pulumi.Input<String?>? identifier,

  /// Creates a unique identifier beginning with the specified prefix. Conflicts with `identifier`.
  final pulumi.Input<String?>? identifierPrefix,

  /// Instance class to use. For details on CPU and memory, see [Scaling for DocumentDB Instances](https://docs.aws.amazon.com/documentdb/latest/developerguide/db-cluster-manage-performance.html#db-cluster-manage-scaling-instance). See the `aws.docdb.getOrderableDbInstance` data source. See [AWS Documentation](https://docs.aws.amazon.com/documentdb/latest/developerguide/db-instance-classes.html#db-instance-class-specs) for complete details.
  final pulumi.Input<String?>? instanceClass,

  /// ARN for the KMS encryption key if one is set to the cluster.
  final pulumi.Input<String?>? kmsKeyId,

  /// KMS key identifier is the key ARN, key ID, alias ARN, or alias name for the KMS key. If you do not specify a value for PerformanceInsightsKMSKeyId, then Amazon DocumentDB uses your default KMS key.
  final pulumi.Input<String?>? performanceInsightsKmsKeyId,

  /// Database port
  final pulumi.Input<int?>? port,

  /// Daily time range during which automated backups are created if automated backups are enabled.
  final pulumi.Input<String?>? preferredBackupWindow,

  /// Window to perform maintenance in. Syntax: "ddd:hh24:mi-ddd:hh24:mi". Eg: "Mon:00:00-Mon:03:00".
  final pulumi.Input<String?>? preferredMaintenanceWindow,

  /// Failover Priority setting on instance level. Default `0`. The reader who has lower tier has higher priority to get promoter to writer.
  final pulumi.Input<int?>? promotionTier,
  final pulumi.Input<bool?>? publiclyAccessible,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether the DB cluster is encrypted.
  final pulumi.Input<bool?>? storageEncrypted,

  /// Map of tags to assign to the instance. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Whether this instance is writable. `False` indicates this instance is a read replica.
  final pulumi.Input<bool?>? writer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyImmediately': ?applyImmediately,
      'arn': ?arn,
      'autoMinorVersionUpgrade': ?autoMinorVersionUpgrade,
      'availabilityZone': ?availabilityZone,
      'caCertIdentifier': ?caCertIdentifier,
      'certificateRotationRestart': ?certificateRotationRestart,
      'clusterIdentifier': ?clusterIdentifier,
      'copyTagsToSnapshot': ?copyTagsToSnapshot,
      'dbSubnetGroupName': ?dbSubnetGroupName,
      'dbiResourceId': ?dbiResourceId,
      'enablePerformanceInsights': ?enablePerformanceInsights,
      'endpoint': ?endpoint,
      'engine': ?engine,
      'engineVersion': ?engineVersion,
      'identifier': ?identifier,
      'identifierPrefix': ?identifierPrefix,
      'instanceClass': ?instanceClass,
      'kmsKeyId': ?kmsKeyId,
      'performanceInsightsKmsKeyId': ?performanceInsightsKmsKeyId,
      'port': ?port,
      'preferredBackupWindow': ?preferredBackupWindow,
      'preferredMaintenanceWindow': ?preferredMaintenanceWindow,
      'promotionTier': ?promotionTier,
      'publiclyAccessible': ?publiclyAccessible,
      'region': ?region,
      'storageEncrypted': ?storageEncrypted,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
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
      certificateRotationRestart: pulumi.decodeOptionalInput(
        map['certificateRotationRestart'],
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
      dbSubnetGroupName: pulumi.decodeOptionalInput(
        map['dbSubnetGroupName'],
        pulumi.decodeString,
      ),
      dbiResourceId: pulumi.decodeOptionalInput(
        map['dbiResourceId'],
        pulumi.decodeString,
      ),
      enablePerformanceInsights: pulumi.decodeOptionalInput(
        map['enablePerformanceInsights'],
        pulumi.decodeBool,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      engineVersion: pulumi.decodeOptionalInput(
        map['engineVersion'],
        pulumi.decodeString,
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
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      performanceInsightsKmsKeyId: pulumi.decodeOptionalInput(
        map['performanceInsightsKmsKeyId'],
        pulumi.decodeString,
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
      writer: pulumi.decodeOptionalInput(map['writer'], pulumi.decodeBool),
    );
  }
}

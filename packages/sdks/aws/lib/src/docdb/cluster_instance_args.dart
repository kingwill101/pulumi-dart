// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_docdb_cluster_instance_cluster_instance_args_doc}
/// The set of arguments for ClusterInstance.
/// {@endtemplate}
/// {@macro pulumi_docdb_cluster_instance_cluster_instance_args_doc}
class const ClusterInstanceArgs({
  /// Whether any database modifications are applied immediately, or during the next maintenance window. Default is`false`.
  final pulumi.Input<bool?>? applyImmediately,

  /// Parameter does not apply to Amazon DocumentDB. Amazon DocumentDB does not perform minor version upgrades regardless of the value set (see [docs](https://docs.aws.amazon.com/documentdb/latest/developerguide/API_DBInstance.html)). Default `true`.
  final pulumi.Input<bool?>? autoMinorVersionUpgrade,

  /// EC2 Availability Zone that the DB instance is created in. See [docs](https://docs.aws.amazon.com/documentdb/latest/developerguide/API_CreateDBInstance.html) about the details.
  final pulumi.Input<String?>? availabilityZone,

  /// Identifier of the certificate authority (CA) certificate for the DB instance.
  final pulumi.Input<String?>? caCertIdentifier,

  /// Whether to restart the DB instance when rotating its SSL/TLS certificate. By default, AWS restarts the DB instance when you rotate your SSL/TLS certificate. The certificate is not updated until the DB instance is restarted. Set to `false` only if you are not using SSL/TLS to connect to the DB instance.
  final pulumi.Input<String?>? certificateRotationRestart,

  /// Identifier of the `aws.docdb.Cluster` in which to launch this instance.
  required final pulumi.Input<String> clusterIdentifier,

  /// Copy all DB instance `tags` to snapshots. Default is `false`.
  final pulumi.Input<bool?>? copyTagsToSnapshot,

  /// Value that indicates whether to enable Performance Insights for the DB Instance. Default `false`. See [docs] (https://docs.aws.amazon.com/documentdb/latest/developerguide/performance-insights.html) about the details.
  final pulumi.Input<bool?>? enablePerformanceInsights,

  /// Name of the database engine to be used for the DocumentDB instance. Defaults to `docdb`. Valid Values: `docdb`.
  final pulumi.Input<String?>? engine,

  /// The identifier for the DocumentDB instance, if omitted, the provider will assign a random, unique identifier.
  final pulumi.Input<String?>? identifier,

  /// Creates a unique identifier beginning with the specified prefix. Conflicts with `identifier`.
  final pulumi.Input<String?>? identifierPrefix,

  /// Instance class to use. For details on CPU and memory, see [Scaling for DocumentDB Instances](https://docs.aws.amazon.com/documentdb/latest/developerguide/db-cluster-manage-performance.html#db-cluster-manage-scaling-instance). See the `aws.docdb.getOrderableDbInstance` data source. See [AWS Documentation](https://docs.aws.amazon.com/documentdb/latest/developerguide/db-instance-classes.html#db-instance-class-specs) for complete details.
  required final pulumi.Input<String> instanceClass,

  /// KMS key identifier is the key ARN, key ID, alias ARN, or alias name for the KMS key. If you do not specify a value for PerformanceInsightsKMSKeyId, then Amazon DocumentDB uses your default KMS key.
  final pulumi.Input<String?>? performanceInsightsKmsKeyId,

  /// Window to perform maintenance in. Syntax: "ddd:hh24:mi-ddd:hh24:mi". Eg: "Mon:00:00-Mon:03:00".
  final pulumi.Input<String?>? preferredMaintenanceWindow,

  /// Failover Priority setting on instance level. Default `0`. The reader who has lower tier has higher priority to get promoter to writer.
  final pulumi.Input<int?>? promotionTier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the instance. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyImmediately': ?applyImmediately,
      'autoMinorVersionUpgrade': ?autoMinorVersionUpgrade,
      'availabilityZone': ?availabilityZone,
      'caCertIdentifier': ?caCertIdentifier,
      'certificateRotationRestart': ?certificateRotationRestart,
      'clusterIdentifier': clusterIdentifier,
      'copyTagsToSnapshot': ?copyTagsToSnapshot,
      'enablePerformanceInsights': ?enablePerformanceInsights,
      'engine': ?engine,
      'identifier': ?identifier,
      'identifierPrefix': ?identifierPrefix,
      'instanceClass': instanceClass,
      'performanceInsightsKmsKeyId': ?performanceInsightsKmsKeyId,
      'preferredMaintenanceWindow': ?preferredMaintenanceWindow,
      'promotionTier': ?promotionTier,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyImmediately: pulumi.decodeOptionalInput(
        map['applyImmediately'],
        pulumi.decodeBool,
      ),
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
      clusterIdentifier: pulumi.decodeInput(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      copyTagsToSnapshot: pulumi.decodeOptionalInput(
        map['copyTagsToSnapshot'],
        pulumi.decodeBool,
      ),
      enablePerformanceInsights: pulumi.decodeOptionalInput(
        map['enablePerformanceInsights'],
        pulumi.decodeBool,
      ),
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      identifier: pulumi.decodeOptionalInput(
        map['identifier'],
        pulumi.decodeString,
      ),
      identifierPrefix: pulumi.decodeOptionalInput(
        map['identifierPrefix'],
        pulumi.decodeString,
      ),
      instanceClass: pulumi.decodeInput(
        map['instanceClass'],
        pulumi.decodeString,
      ),
      performanceInsightsKmsKeyId: pulumi.decodeOptionalInput(
        map['performanceInsightsKmsKeyId'],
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
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'global_cluster_global_cluster_member.dart';

/// Input properties used for looking up and filtering GlobalCluster resources.
class const GlobalClusterState({
  /// RDS Global Cluster ARN.
  final pulumi.Input<String?>? arn,

  /// Name for an automatically created database on cluster creation. Pulumi will only perform drift detection if a configuration value is provided.
  final pulumi.Input<String?>? databaseName,

  /// If the Global Cluster should have deletion protection enabled. The database can't be deleted when this value is set to `true`. The default is `false`.
  final pulumi.Input<bool?>? deletionProtection,

  /// Writer endpoint for the new global database cluster. This endpoint always points to the writer DB instance in the current primary cluster.
  final pulumi.Input<String?>? endpoint,

  /// Name of the database engine to be used for this DB cluster. The provider will only perform drift detection if a configuration value is provided. Valid values: `aurora`, `aurora-mysql`, `aurora-postgresql`. Defaults to `aurora`. Conflicts with `sourceDbClusterIdentifier`.
  final pulumi.Input<String?>? engine,

  /// Life cycle type for this DB instance. This setting applies only to Aurora PostgreSQL-based global databases. Valid values are `open-source-rds-extended-support`, `open-source-rds-extended-support-disabled`. Default value is `open-source-rds-extended-support`. [Using Amazon RDS Extended Support]: https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/extended-support.html
  final pulumi.Input<String?>? engineLifecycleSupport,

  /// Engine version of the Aurora global database. The `engine`, `engineVersion`, and `instanceClass` (on the `aws.rds.ClusterInstance`) must together support global databases. See [Using Amazon Aurora global databases](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/aurora-global-database.html) for more information. By upgrading the engine version, the provider will upgrade cluster members. **NOTE:** To avoid an `inconsistent final plan` error while upgrading, use the `lifecycle` `ignoreChanges` for `engineVersion` meta argument on the associated `aws.rds.Cluster` resource as shown above in Upgrading Engine Versions example.
  final pulumi.Input<String?>? engineVersion,

  /// Running version of the database engine.
  final pulumi.Input<String?>? engineVersionActual,

  /// Enable to remove DB Cluster members from Global Cluster on destroy. Required with `sourceDbClusterIdentifier`.
  final pulumi.Input<bool?>? forceDestroy,

  /// Global cluster identifier.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? globalClusterIdentifier,

  /// Set of objects containing Global Cluster members.
  final pulumi.Input<List<GlobalClusterGlobalClusterMember>?>?
  globalClusterMembers,

  /// AWS Region-unique, immutable identifier for the global database cluster. This identifier is found in AWS CloudTrail log entries whenever the AWS KMS key for the DB cluster is accessed.
  final pulumi.Input<String?>? globalClusterResourceId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN to use as the primary DB Cluster of the Global Cluster on creation. Pulumi cannot perform drift detection of this value. **NOTE:** After initial creation, this argument can be removed and replaced with `engine` and `engineVersion`. This allows upgrading the engine version of the Global Cluster.
  final pulumi.Input<String?>? sourceDbClusterIdentifier,

  /// Whether the DB cluster is encrypted. The default is `false` unless `sourceDbClusterIdentifier` is specified and encrypted. The provider will only perform drift detection if a configuration value is provided.
  final pulumi.Input<bool?>? storageEncrypted,

  /// Map of tags to assign to the DB cluster. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  ///
  /// &gt; When both `sourceDbClusterIdentifier` and `engine`/`engineVersion` are set, all engine related values will be ignored during creation. The global cluster will inherit the `engine` and `engineVersion` values from the source cluster. After the first apply, any differences between the inherited and configured values will trigger an in-place update.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'databaseName': ?databaseName,
      'deletionProtection': ?deletionProtection,
      'endpoint': ?endpoint,
      'engine': ?engine,
      'engineLifecycleSupport': ?engineLifecycleSupport,
      'engineVersion': ?engineVersion,
      'engineVersionActual': ?engineVersionActual,
      'forceDestroy': ?forceDestroy,
      'globalClusterIdentifier': ?globalClusterIdentifier,
      'globalClusterMembers':
          ?pulumi.Input.mapOptionalInputValue<
            List<GlobalClusterGlobalClusterMember>,
            List<Map<String, dynamic>>
          >(
            globalClusterMembers,
            (value) =>
                pulumi.Input.encodeList<
                  GlobalClusterGlobalClusterMember,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'globalClusterResourceId': ?globalClusterResourceId,
      'region': ?region,
      'sourceDbClusterIdentifier': ?sourceDbClusterIdentifier,
      'storageEncrypted': ?storageEncrypted,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptionalInput(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      engineLifecycleSupport: pulumi.decodeOptionalInput(
        map['engineLifecycleSupport'],
        pulumi.decodeString,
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
      globalClusterIdentifier: pulumi.decodeOptionalInput(
        map['globalClusterIdentifier'],
        pulumi.decodeString,
      ),
      globalClusterMembers: pulumi.decodeOptionalInput(
        map['globalClusterMembers'],
        (value) => pulumi.decodeObjectList(
          value,
          GlobalClusterGlobalClusterMember.fromMap,
        ),
      ),
      globalClusterResourceId: pulumi.decodeOptionalInput(
        map['globalClusterResourceId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sourceDbClusterIdentifier: pulumi.decodeOptionalInput(
        map['sourceDbClusterIdentifier'],
        pulumi.decodeString,
      ),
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
    );
  }
}

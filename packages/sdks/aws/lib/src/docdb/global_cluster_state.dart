// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'global_cluster_global_cluster_member.dart';

/// Input properties used for looking up and filtering GlobalCluster resources.
class const GlobalClusterState({
  /// Global Cluster ARN
  final pulumi.Input<String?>? arn,

  /// Name for an automatically created database on cluster creation.
  final pulumi.Input<String?>? databaseName,

  /// If the Global Cluster should have deletion protection enabled. The database can't be deleted when this value is set to `true`. The default is `false`.
  final pulumi.Input<bool?>? deletionProtection,

  /// Name of the database engine to be used for this DB cluster. The provider will only perform drift detection if a configuration value is provided. Current Valid values: `docdb`. Defaults to `docdb`. Conflicts with `sourceDbClusterIdentifier`.
  final pulumi.Input<String?>? engine,

  /// Engine version of the global database. Upgrading the engine version will result in all cluster members being immediately updated and will.
  /// * **NOTE:** Upgrading major versions is not supported.
  final pulumi.Input<String?>? engineVersion,

  /// The global cluster identifier.
  final pulumi.Input<String?>? globalClusterIdentifier,

  /// Set of objects containing Global Cluster members.
  final pulumi.Input<List<GlobalClusterGlobalClusterMember>?>?
  globalClusterMembers,

  /// AWS Region-unique, immutable identifier for the global database cluster. This identifier is found in AWS CloudTrail log entries whenever the AWS KMS key for the DB cluster is accessed.
  final pulumi.Input<String?>? globalClusterResourceId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN to use as the primary DB Cluster of the Global Cluster on creation. Pulumi cannot perform drift detection of this value.
  final pulumi.Input<String?>? sourceDbClusterIdentifier,
  final pulumi.Input<String?>? status,

  /// Specifies whether the DB cluster is encrypted. The default is `false` unless `sourceDbClusterIdentifier` is specified and encrypted. The provider will only perform drift detection if a configuration value is provided.
  final pulumi.Input<bool?>? storageEncrypted,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'databaseName': ?databaseName,
      'deletionProtection': ?deletionProtection,
      'engine': ?engine,
      'engineVersion': ?engineVersion,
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
      'status': ?status,
      'storageEncrypted': ?storageEncrypted,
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
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      engineVersion: pulumi.decodeOptionalInput(
        map['engineVersion'],
        pulumi.decodeString,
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
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      storageEncrypted: pulumi.decodeOptionalInput(
        map['storageEncrypted'],
        pulumi.decodeBool,
      ),
    );
  }
}

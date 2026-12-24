// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'elastic_cluster_timeouts.dart';

/// Input properties used for looking up and filtering ElasticCluster resources.
class const ElasticClusterState({
  /// Name of the Elastic DocumentDB cluster administrator
  final pulumi.Input<String?>? adminUserName,

  /// Password for the Elastic DocumentDB cluster administrator. Can contain any printable ASCII characters. Must be at least 8 characters
  final pulumi.Input<String?>? adminUserPassword,

  /// ARN of the DocumentDB Elastic Cluster
  final pulumi.Input<String?>? arn,

  /// Authentication type for the Elastic DocumentDB cluster. Valid values are `PLAIN_TEXT` and `SECRET_ARN`
  final pulumi.Input<String?>? authType,

  /// The number of days for which automatic snapshots are retained. It should be in between 1 and 35. If not specified, the default value of 1 is set.
  final pulumi.Input<int?>? backupRetentionPeriod,

  /// The DNS address of the DocDB instance
  final pulumi.Input<String?>? endpoint,

  /// ARN of a KMS key that is used to encrypt the Elastic DocumentDB cluster. If not specified, the default encryption key that KMS creates for your account is used.
  final pulumi.Input<String?>? kmsKeyId,

  /// Name of the Elastic DocumentDB cluster
  final pulumi.Input<String?>? name,

  /// The daily time range during which automated backups are created if automated backups are enabled, as determined by the `backupRetentionPeriod`.
  final pulumi.Input<String?>? preferredBackupWindow,

  /// Weekly time range during which system maintenance can occur in UTC. Format: `ddd:hh24:mi-ddd:hh24:mi`. If not specified, AWS will choose a random 30-minute window on a random day of the week.
  final pulumi.Input<String?>? preferredMaintenanceWindow,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Number of vCPUs assigned to each elastic cluster shard. Maximum is 64. Allowed values are 2, 4, 8, 16, 32, 64
  final pulumi.Input<int?>? shardCapacity,

  /// Number of shards assigned to the elastic cluster. Maximum is 32
  ///
  /// The following arguments are optional:
  final pulumi.Input<int?>? shardCount,

  /// Number of replica instances applying to all shards in the elastic cluster. If not specified, the default value of 2 is set.
  final pulumi.Input<int?>? shardInstanceCount,

  /// IDs of subnets in which the Elastic DocumentDB Cluster operates.
  final pulumi.Input<List<String>?>? subnetIds,

  /// A map of tags to assign to the collection. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<ElasticClusterTimeouts?>? timeouts,

  /// List of VPC security groups to associate with the Elastic DocumentDB Cluster
  ///
  /// For more detailed documentation about each argument, refer to
  /// the [AWS official documentation](https://docs.aws.amazon.com/cli/latest/reference/docdb-elastic/create-cluster.html).
  final pulumi.Input<List<String>?>? vpcSecurityGroupIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminUserName': ?adminUserName,
      'adminUserPassword': ?adminUserPassword,
      'arn': ?arn,
      'authType': ?authType,
      'backupRetentionPeriod': ?backupRetentionPeriod,
      'endpoint': ?endpoint,
      'kmsKeyId': ?kmsKeyId,
      'name': ?name,
      'preferredBackupWindow': ?preferredBackupWindow,
      'preferredMaintenanceWindow': ?preferredMaintenanceWindow,
      'region': ?region,
      'shardCapacity': ?shardCapacity,
      'shardCount': ?shardCount,
      'shardInstanceCount': ?shardInstanceCount,
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticClusterTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'vpcSecurityGroupIds': ?vpcSecurityGroupIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminUserName: pulumi.decodeOptionalInput(
        map['adminUserName'],
        pulumi.decodeString,
      ),
      adminUserPassword: pulumi.decodeOptionalInput(
        map['adminUserPassword'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      authType: pulumi.decodeOptionalInput(
        map['authType'],
        pulumi.decodeString,
      ),
      backupRetentionPeriod: pulumi.decodeOptionalInput(
        map['backupRetentionPeriod'],
        pulumi.decodeInt,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      preferredBackupWindow: pulumi.decodeOptionalInput(
        map['preferredBackupWindow'],
        pulumi.decodeString,
      ),
      preferredMaintenanceWindow: pulumi.decodeOptionalInput(
        map['preferredMaintenanceWindow'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      shardCapacity: pulumi.decodeOptionalInput(
        map['shardCapacity'],
        pulumi.decodeInt,
      ),
      shardCount: pulumi.decodeOptionalInput(
        map['shardCount'],
        pulumi.decodeInt,
      ),
      shardInstanceCount: pulumi.decodeOptionalInput(
        map['shardInstanceCount'],
        pulumi.decodeInt,
      ),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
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
        ElasticClusterTimeouts.fromMap,
      ),
      vpcSecurityGroupIds: pulumi.decodeOptionalInput(
        map['vpcSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

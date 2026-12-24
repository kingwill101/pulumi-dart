// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'db_cluster_db_backup_configuration.dart';
import 'db_cluster_log_delivery_configuration.dart';
import 'db_cluster_maintenance_schedule.dart';
import 'db_cluster_restore.dart';
import 'db_cluster_timeouts.dart';

/// Input properties used for looking up and filtering DbCluster resources.
class const DbClusterState({
  /// Amount of storage in GiB (gibibytes). The minimum value is `20`, the maximum value is `16384`. The argument `dbStorageType` places restrictions on this argument's minimum value. The following is a list of `dbStorageType` values and the corresponding minimum value for `allocatedStorage`: `"InfluxIOIncludedT1": `20`, `"InfluxIOIncludedT2" and `"InfluxIOIncludedT3": `400`. This field is forbidden for InfluxDB V3 clusters (when using an InfluxDB V3 DB parameter group).
  final pulumi.Input<int?>? allocatedStorage,

  /// ARN of the Timestream for InfluxDB cluster.
  final pulumi.Input<String?>? arn,

  /// Name of the initial InfluxDB bucket. All InfluxDB data is stored in a bucket. A bucket combines the concept of a database and a retention period (the duration of time that each data point persists). A bucket belongs to an organization. Along with `organization`, `username`, and `password`, this argument will be stored in the secret referred to by the `influxAuthParametersSecretArn` attribute. This field is forbidden for InfluxDB V3 clusters (when using an InfluxDB V3 DB parameter group).
  final pulumi.Input<String?>? bucket,

  /// Automated backup schedules for the DB cluster. Up to four blocks are supported. This argument is updatable. See `dbBackupConfiguration` Block below.
  final pulumi.Input<List<DbClusterDbBackupConfiguration>?>?
  dbBackupConfigurations,

  /// Timestream for InfluxDB DB instance type to run InfluxDB on. Valid options are: `"db.influx.medium"`, `"db.influx.large"`, `"db.influx.xlarge"`, `"db.influx.2xlarge"`, `"db.influx.4xlarge"`, `"db.influx.8xlarge"`, `"db.influx.12xlarge"`, and `"db.influx.16xlarge"`. This argument is updatable.
  final pulumi.Input<String?>? dbInstanceType,

  /// ID of the DB parameter group assigned to your cluster. This argument is updatable. If added to an existing Timestream for InfluxDB cluster or given a new value, will cause an in-place update to the cluster. However, if a cluster already has a value for `dbParameterGroupIdentifier`, removing `dbParameterGroupIdentifier` will cause the cluster to be destroyed and recreated.
  final pulumi.Input<String?>? dbParameterGroupIdentifier,

  /// Timestream for InfluxDB DB storage type to read and write InfluxDB data. You can choose between 3 different types of provisioned Influx IOPS included storage according to your workloads requirements: Influx IO Included 3000 IOPS, Influx IO Included 12000 IOPS, Influx IO Included 16000 IOPS. Valid options are: `"InfluxIOIncludedT1"`, `"InfluxIOIncludedT2"`, and `"InfluxIOIncludedT3"`. If you use `"InfluxIOIncludedT2" or "InfluxIOIncludedT3", the minimum value for `allocatedStorage` is 400.
  final pulumi.Input<String?>? dbStorageType,

  /// Type of cluster to create. Valid options are: `"MULTI_NODE_READ_REPLICAS"`. This field is forbidden for InfluxDB V3 clusters (when using an InfluxDB V3 DB parameter group).
  final pulumi.Input<String?>? deploymentType,

  /// Endpoint used to connect to InfluxDB. The default InfluxDB port is 8086.
  final pulumi.Input<String?>? endpoint,

  /// Database engine type of the DB cluster.
  final pulumi.Input<String?>? engineType,

  /// Behavior of failure recovery when the primary node of the cluster fails. Valid options are: `"AUTOMATIC"` and `"NO_FAILOVER"`.
  final pulumi.Input<String?>? failoverMode,

  /// ARN of the AWS Secrets Manager secret containing the initial InfluxDB authorization parameters. For InfluxDB V2 clusters, the secret value is a JSON formatted key-value pair holding InfluxDB authorization values: organization, bucket, username, and password. For InfluxDB V3 clusters, the secret contains the InfluxDB admin token.
  final pulumi.Input<String?>? influxAuthParametersSecretArn,

  /// Configuration for sending InfluxDB engine logs to a specified S3 bucket. This argument is updatable.
  final pulumi.Input<DbClusterLogDeliveryConfiguration?>?
  logDeliveryConfiguration,

  /// Maintenance schedule for the DB cluster, including the preferred maintenance window and timezone. This argument is updatable. This field is only supported for InfluxDB V3 clusters (when using an InfluxDB V3 DB parameter group).
  final pulumi.Input<DbClusterMaintenanceSchedule?>? maintenanceSchedule,

  /// Name that uniquely identifies the DB cluster when interacting with the Amazon Timestream for InfluxDB API and CLI commands. This name will also be a prefix included in the endpoint. Cluster names must be unique per customer and per region. The argument must start with a letter, cannot contain consecutive hyphens (`-`) and cannot end with a hyphen.
  ///
  /// &gt; **Note:** When the `restore` block is configured, `allocatedStorage`, `dbInstanceType`, `dbStorageType`, and the InfluxDB V2 credential arguments are inherited from the backup and must be omitted when the DB cluster is created. After creation, `dbInstanceType` can be set to update the DB cluster in-place. `name` is always required, and `vpcSecurityGroupIds` and `vpcSubnetIds` may optionally be provided to override the values from the backup.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Network type of the Timestream for InfluxDB cluster. `IPV4` can communicate over IPv4 protocol only, and `DUAL` can communicate over both IPv4 and IPv6 protocols.
  final pulumi.Input<String?>? networkType,

  /// Name of the initial organization for the initial admin user in InfluxDB. An InfluxDB organization is a workspace for a group of users. Along with `bucket`, `username`, and `password`, this argument will be stored in the secret referred to by the `influxAuthParametersSecretArn` attribute. This field is forbidden for InfluxDB V3 clusters (when using an InfluxDB V3 DB parameter group).
  final pulumi.Input<String?>? organization,

  /// Password of the initial admin user created in InfluxDB. This password will allow you to access the InfluxDB UI to perform various administrative tasks and also use the InfluxDB CLI to create an operator token. Along with `bucket`, `username`, and `organization`, this argument will be stored in the secret referred to by the `influxAuthParametersSecretArn` attribute. This field is forbidden for InfluxDB V3 clusters (when using an InfluxDB V3 DB parameter group) as the AWS API rejects it.
  final pulumi.Input<String?>? password,

  /// Port on which the cluster accepts connections. Valid values: `1024`-`65535`. Cannot be `2375`-`2376`, `7788`-`7799`, `8090`, or `51678`-`51680`. This argument is updatable.
  final pulumi.Input<int?>? port,

  /// Whether to configure the DB cluster with a public IP to facilitate access. Other resources, such as a VPC, a subnet, an internet gateway, and a route table with routes, are also required to enable public access, in addition to this argument. See "Usage with Public Internet Access Enabled" for an example configuration with all required resources for public internet access.
  final pulumi.Input<bool?>? publiclyAccessible,

  /// Endpoint used to connect to the Timestream for InfluxDB cluster for read-only operations.
  final pulumi.Input<String?>? readerEndpoint,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Restore the DB cluster from an existing backup instead of creating a new one. Adding the block or changing its arguments replaces the DB cluster. Removing the block after creation leaves the DB cluster in place, unless arguments for a normal create such as `bucket` or `password` are set at the same time, which replaces it. See `restore` Block below.
  final pulumi.Input<DbClusterRestore?>? restore,

  /// ID of the backup that the DB cluster was restored from. Retained after the `restore` block is removed.
  final pulumi.Input<String?>? restoredFromDbBackupId,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<DbClusterTimeouts?>? timeouts,

  /// Username of the initial admin user created in InfluxDB. Must start with a letter and can't end with a hyphen or contain two consecutive hyphens. This username will allow you to access the InfluxDB UI to perform various administrative tasks and also use the InfluxDB CLI to create an operator token. Along with `bucket`, `organization`, and `password`, this argument will be stored in the secret referred to by the `influxAuthParametersSecretArn` attribute. This field is forbidden for InfluxDB V3 clusters (when using an InfluxDB V3 DB parameter group).
  final pulumi.Input<String?>? username,

  /// List of VPC security group IDs to associate with the cluster.
  final pulumi.Input<List<String>?>? vpcSecurityGroupIds,

  /// List of VPC subnet IDs to associate with the cluster. Provide at least two VPC subnet IDs in different availability zones when deploying with a Multi-AZ standby.
  final pulumi.Input<List<String>?>? vpcSubnetIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedStorage': ?allocatedStorage,
      'arn': ?arn,
      'bucket': ?bucket,
      'dbBackupConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<DbClusterDbBackupConfiguration>,
            List<Map<String, dynamic>>
          >(
            dbBackupConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  DbClusterDbBackupConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dbInstanceType': ?dbInstanceType,
      'dbParameterGroupIdentifier': ?dbParameterGroupIdentifier,
      'dbStorageType': ?dbStorageType,
      'deploymentType': ?deploymentType,
      'endpoint': ?endpoint,
      'engineType': ?engineType,
      'failoverMode': ?failoverMode,
      'influxAuthParametersSecretArn': ?influxAuthParametersSecretArn,
      'logDeliveryConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DbClusterLogDeliveryConfiguration,
            Map<String, dynamic>
          >(logDeliveryConfiguration, (value) => value.toMap()),
      'maintenanceSchedule':
          ?pulumi.Input.mapOptionalInputValue<
            DbClusterMaintenanceSchedule,
            Map<String, dynamic>
          >(maintenanceSchedule, (value) => value.toMap()),
      'name': ?name,
      'networkType': ?networkType,
      'organization': ?organization,
      'password': ?password,
      'port': ?port,
      'publiclyAccessible': ?publiclyAccessible,
      'readerEndpoint': ?readerEndpoint,
      'region': ?region,
      'restore':
          ?pulumi.Input.mapOptionalInputValue<
            DbClusterRestore,
            Map<String, dynamic>
          >(restore, (value) => value.toMap()),
      'restoredFromDbBackupId': ?restoredFromDbBackupId,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            DbClusterTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'username': ?username,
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
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      dbBackupConfigurations: pulumi.decodeOptionalInput(
        map['dbBackupConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          DbClusterDbBackupConfiguration.fromMap,
        ),
      ),
      dbInstanceType: pulumi.decodeOptionalInput(
        map['dbInstanceType'],
        pulumi.decodeString,
      ),
      dbParameterGroupIdentifier: pulumi.decodeOptionalInput(
        map['dbParameterGroupIdentifier'],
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
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      engineType: pulumi.decodeOptionalInput(
        map['engineType'],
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
      logDeliveryConfiguration: pulumi.decodeOptionalObjectInput(
        map['logDeliveryConfiguration'],
        DbClusterLogDeliveryConfiguration.fromMap,
      ),
      maintenanceSchedule: pulumi.decodeOptionalObjectInput(
        map['maintenanceSchedule'],
        DbClusterMaintenanceSchedule.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkType: pulumi.decodeOptionalInput(
        map['networkType'],
        pulumi.decodeString,
      ),
      organization: pulumi.decodeOptionalInput(
        map['organization'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      publiclyAccessible: pulumi.decodeOptionalInput(
        map['publiclyAccessible'],
        pulumi.decodeBool,
      ),
      readerEndpoint: pulumi.decodeOptionalInput(
        map['readerEndpoint'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      restore: pulumi.decodeOptionalObjectInput(
        map['restore'],
        DbClusterRestore.fromMap,
      ),
      restoredFromDbBackupId: pulumi.decodeOptionalInput(
        map['restoredFromDbBackupId'],
        pulumi.decodeString,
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
        DbClusterTimeouts.fromMap,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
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

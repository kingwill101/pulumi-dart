// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_master_user_secret.dart';

/// Result data returned by getInstance.
class const GetInstanceResult({
  /// Hostname of the RDS instance. See also `endpoint` and `port`.
  final String? address,

  /// Allocated storage size specified in gigabytes.
  final int? allocatedStorage,

  /// Whether minor version patches are applied automatically.
  final bool? autoMinorVersionUpgrade,

  /// Name of the Availability Zone the DB instance is located in.
  final String? availabilityZone,

  /// Number of days for which automatic DB snapshots are retained.
  final int? backupRetentionPeriod,

  /// Identifier of the CA certificate for the DB instance.
  final String? caCertIdentifier,

  /// Mode of Database Insights that is enabled for the DB instance.
  final String? databaseInsightsMode,

  /// If the DB instance is a member of a DB cluster, contains the name of the DB cluster that the DB instance is a member of.
  final String? dbClusterIdentifier,

  /// ARN for the DB instance.
  final String? dbInstanceArn,

  /// Name of the compute and memory capacity class of the DB instance.
  final String? dbInstanceClass,
  final String? dbInstanceIdentifier,

  /// Port that the DB instance listens on.
  final int? dbInstancePort,

  /// Name of the initial database of this instance that was provided at create time, if one was specified when the DB instance was created. This same name is returned for the life of the DB instance.
  final String? dbName,

  /// Provides the list of DB parameter groups applied to this DB instance.
  final List<String>? dbParameterGroups,

  /// Name of the subnet group associated with the DB instance.
  final String? dbSubnetGroup,

  /// List of log types to export to CloudWatch.
  final List<String>? enabledCloudwatchLogsExports,

  /// Connection endpoint in `address:port` format.
  final String? endpoint,

  /// Provides the name of the database engine to be used for this DB instance.
  final String? engine,

  /// Database engine version.
  final String? engineVersion,

  /// Canonical hosted zone ID of the DB instance (to be used in a Route 53 Alias record).
  final String? hostedZoneId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Provisioned IOPS (I/O operations per second) value.
  final int? iops,

  /// Amazon Web Services KMS key identifier that is used to encrypt the secret.
  final String? kmsKeyId,

  /// License model information for this DB instance.
  final String? licenseModel,

  /// Provides the master user secret. Only available when `manageMasterUserPassword` is set to true. Documented below.
  final List<GetInstanceMasterUserSecret>? masterUserSecrets,

  /// Master username for the DB instance.
  final String? masterUsername,

  /// Upper limit to which Amazon RDS can automatically scale the storage of the DB instance.
  final int? maxAllocatedStorage,

  /// Interval, in seconds, between points when Enhanced Monitoring metrics are collected for the DB instance.
  final int? monitoringInterval,

  /// ARN for the IAM role that permits RDS to send Enhanced Monitoring metrics to CloudWatch Logs.
  final String? monitoringRoleArn,

  /// If the DB instance is a Multi-AZ deployment.
  final bool? multiAz,

  /// Whether the DB instance uses the multi-tenant configuration of the Oracle CDB architecture.
  final bool? multiTenant,

  /// Network type of the DB instance.
  final String? networkType,

  /// Provides the list of option group memberships for this DB instance.
  final List<String>? optionGroupMemberships,

  /// Database endpoint port, primarily used by an Aurora DB cluster. For a conventional RDS DB instance, the `dbInstancePort` is typically the preferred choice.
  final int? port,

  /// Daily time range during which automated backups are created.
  final String? preferredBackupWindow,

  /// Weekly time range during which system maintenance can occur in UTC.
  final String? preferredMaintenanceWindow,

  /// Accessibility options for the DB instance.
  final bool? publiclyAccessible,
  final String? region,

  /// Identifier of the source DB that this is a replica of.
  final String? replicateSourceDb,

  /// Identifier of the source Multi-AZ DB cluster that this is a replica of.
  final String? replicateSourceDbCluster,

  /// RDS Resource ID of this instance.
  final String? resourceId,

  /// Whether the DB instance is encrypted.
  final bool? storageEncrypted,

  /// Storage throughput value for the DB instance.
  final int? storageThroughput,

  /// Storage type associated with DB instance.
  final String? storageType,
  final Map<String, String>? tags,

  /// Time zone of the DB instance.
  final String? timezone,

  /// Order in which the instances are upgraded (`first`, `second`, `last`). See [the AWS documentation](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/Aurora.Maintenance.AMVU.UpgradeRollout.html) for details.
  final String? upgradeRolloutOrder,

  /// Provides a list of VPC security group elements that the DB instance belongs to.
  final List<String>? vpcSecurityGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'allocatedStorage': ?allocatedStorage,
      'autoMinorVersionUpgrade': ?autoMinorVersionUpgrade,
      'availabilityZone': ?availabilityZone,
      'backupRetentionPeriod': ?backupRetentionPeriod,
      'caCertIdentifier': ?caCertIdentifier,
      'databaseInsightsMode': ?databaseInsightsMode,
      'dbClusterIdentifier': ?dbClusterIdentifier,
      'dbInstanceArn': ?dbInstanceArn,
      'dbInstanceClass': ?dbInstanceClass,
      'dbInstanceIdentifier': ?dbInstanceIdentifier,
      'dbInstancePort': ?dbInstancePort,
      'dbName': ?dbName,
      'dbParameterGroups': ?dbParameterGroups,
      'dbSubnetGroup': ?dbSubnetGroup,
      'enabledCloudwatchLogsExports': ?enabledCloudwatchLogsExports,
      'endpoint': ?endpoint,
      'engine': ?engine,
      'engineVersion': ?engineVersion,
      'hostedZoneId': ?hostedZoneId,
      'id': ?id,
      'iops': ?iops,
      'kmsKeyId': ?kmsKeyId,
      'licenseModel': ?licenseModel,
      'masterUserSecrets': ?switch (masterUserSecrets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceMasterUserSecret,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'masterUsername': ?masterUsername,
      'maxAllocatedStorage': ?maxAllocatedStorage,
      'monitoringInterval': ?monitoringInterval,
      'monitoringRoleArn': ?monitoringRoleArn,
      'multiAz': ?multiAz,
      'multiTenant': ?multiTenant,
      'networkType': ?networkType,
      'optionGroupMemberships': ?optionGroupMemberships,
      'port': ?port,
      'preferredBackupWindow': ?preferredBackupWindow,
      'preferredMaintenanceWindow': ?preferredMaintenanceWindow,
      'publiclyAccessible': ?publiclyAccessible,
      'region': ?region,
      'replicateSourceDb': ?replicateSourceDb,
      'replicateSourceDbCluster': ?replicateSourceDbCluster,
      'resourceId': ?resourceId,
      'storageEncrypted': ?storageEncrypted,
      'storageThroughput': ?storageThroughput,
      'storageType': ?storageType,
      'tags': ?tags,
      'timezone': ?timezone,
      'upgradeRolloutOrder': ?upgradeRolloutOrder,
      'vpcSecurityGroups': ?vpcSecurityGroups,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptional(map['address'], pulumi.decodeString),
      allocatedStorage: pulumi.decodeOptional(
        map['allocatedStorage'],
        pulumi.decodeInt,
      ),
      autoMinorVersionUpgrade: pulumi.decodeOptional(
        map['autoMinorVersionUpgrade'],
        pulumi.decodeBool,
      ),
      availabilityZone: pulumi.decodeOptional(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      backupRetentionPeriod: pulumi.decodeOptional(
        map['backupRetentionPeriod'],
        pulumi.decodeInt,
      ),
      caCertIdentifier: pulumi.decodeOptional(
        map['caCertIdentifier'],
        pulumi.decodeString,
      ),
      databaseInsightsMode: pulumi.decodeOptional(
        map['databaseInsightsMode'],
        pulumi.decodeString,
      ),
      dbClusterIdentifier: pulumi.decodeOptional(
        map['dbClusterIdentifier'],
        pulumi.decodeString,
      ),
      dbInstanceArn: pulumi.decodeOptional(
        map['dbInstanceArn'],
        pulumi.decodeString,
      ),
      dbInstanceClass: pulumi.decodeOptional(
        map['dbInstanceClass'],
        pulumi.decodeString,
      ),
      dbInstanceIdentifier: pulumi.decodeOptional(
        map['dbInstanceIdentifier'],
        pulumi.decodeString,
      ),
      dbInstancePort: pulumi.decodeOptional(
        map['dbInstancePort'],
        pulumi.decodeInt,
      ),
      dbName: pulumi.decodeOptional(map['dbName'], pulumi.decodeString),
      dbParameterGroups: pulumi.decodeOptional(
        map['dbParameterGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dbSubnetGroup: pulumi.decodeOptional(
        map['dbSubnetGroup'],
        pulumi.decodeString,
      ),
      enabledCloudwatchLogsExports: pulumi.decodeOptional(
        map['enabledCloudwatchLogsExports'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      engine: pulumi.decodeOptional(map['engine'], pulumi.decodeString),
      engineVersion: pulumi.decodeOptional(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      hostedZoneId: pulumi.decodeOptional(
        map['hostedZoneId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      iops: pulumi.decodeOptional(map['iops'], pulumi.decodeInt),
      kmsKeyId: pulumi.decodeOptional(map['kmsKeyId'], pulumi.decodeString),
      licenseModel: pulumi.decodeOptional(
        map['licenseModel'],
        pulumi.decodeString,
      ),
      masterUserSecrets: pulumi.decodeOptional(
        map['masterUserSecrets'],
        (value) =>
            pulumi.decodeObjectList(value, GetInstanceMasterUserSecret.fromMap),
      ),
      masterUsername: pulumi.decodeOptional(
        map['masterUsername'],
        pulumi.decodeString,
      ),
      maxAllocatedStorage: pulumi.decodeOptional(
        map['maxAllocatedStorage'],
        pulumi.decodeInt,
      ),
      monitoringInterval: pulumi.decodeOptional(
        map['monitoringInterval'],
        pulumi.decodeInt,
      ),
      monitoringRoleArn: pulumi.decodeOptional(
        map['monitoringRoleArn'],
        pulumi.decodeString,
      ),
      multiAz: pulumi.decodeOptional(map['multiAz'], pulumi.decodeBool),
      multiTenant: pulumi.decodeOptional(map['multiTenant'], pulumi.decodeBool),
      networkType: pulumi.decodeOptional(
        map['networkType'],
        pulumi.decodeString,
      ),
      optionGroupMemberships: pulumi.decodeOptional(
        map['optionGroupMemberships'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      preferredBackupWindow: pulumi.decodeOptional(
        map['preferredBackupWindow'],
        pulumi.decodeString,
      ),
      preferredMaintenanceWindow: pulumi.decodeOptional(
        map['preferredMaintenanceWindow'],
        pulumi.decodeString,
      ),
      publiclyAccessible: pulumi.decodeOptional(
        map['publiclyAccessible'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      replicateSourceDb: pulumi.decodeOptional(
        map['replicateSourceDb'],
        pulumi.decodeString,
      ),
      replicateSourceDbCluster: pulumi.decodeOptional(
        map['replicateSourceDbCluster'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptional(map['resourceId'], pulumi.decodeString),
      storageEncrypted: pulumi.decodeOptional(
        map['storageEncrypted'],
        pulumi.decodeBool,
      ),
      storageThroughput: pulumi.decodeOptional(
        map['storageThroughput'],
        pulumi.decodeInt,
      ),
      storageType: pulumi.decodeOptional(
        map['storageType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timezone: pulumi.decodeOptional(map['timezone'], pulumi.decodeString),
      upgradeRolloutOrder: pulumi.decodeOptional(
        map['upgradeRolloutOrder'],
        pulumi.decodeString,
      ),
      vpcSecurityGroups: pulumi.decodeOptional(
        map['vpcSecurityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

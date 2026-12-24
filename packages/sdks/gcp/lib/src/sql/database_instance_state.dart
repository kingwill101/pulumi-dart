// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_instance_blue_green_deployment.dart';
import 'database_instance_clone.dart';
import 'database_instance_dns_name.dart';
import 'database_instance_ip_address.dart';
import 'database_instance_point_in_time_restore_context.dart';
import 'database_instance_replica_configuration.dart';
import 'database_instance_replication_cluster.dart';
import 'database_instance_restore_backup_context.dart';
import 'database_instance_server_ca_cert.dart';
import 'database_instance_settings.dart';

/// Input properties used for looking up and filtering DatabaseInstance resources.
class const DatabaseInstanceState({
  /// The list of all maintenance versions applicable on the instance.
  final pulumi.Input<List<String>?>? availableMaintenanceVersions,

  /// The backupdrBackup needed to restore the database to a backup run. This field will
  /// cause the provider to trigger the database to restore from the backup run indicated. The configuration is detailed below.
  /// **NOTE:** Restoring from a backup is an imperative action and not recommended via this provider. Adding or modifying this
  /// block during resource creation/update will trigger the restore action after the resource is created/updated.
  final pulumi.Input<String?>? backupdrBackup,

  /// The configuration for a Cloud SQL Blue-Green Deployment on this instance. The configuration is detailed below.
  /// &gt; **WARNING:** Because `blueGreenDeployment` is authoritatively managed by Terraform on the primary instance resource, if a Blue-Green Deployment is created on this instance outside of Terraform (for example, via `gcloud` or the Cloud Console) and the `blueGreenDeployment` block is not present in your Terraform configuration, running `pulumi up` will delete the out-of-band Blue-Green Deployment along with its green target instance.
  final pulumi.Input<DatabaseInstanceBlueGreenDeployment?>? blueGreenDeployment,

  /// The context needed to create this instance as a clone of another instance. When this field is set during
  /// resource creation, this provider will attempt to clone another instance as indicated in the context. The
  /// configuration is detailed below.
  final pulumi.Input<DatabaseInstanceClone?>? clone,

  /// The connection name of the instance to be used in
  /// connection strings. For example, when connecting with [Cloud SQL Proxy](https://cloud.google.com/sql/docs/mysql/connect-admin-proxy).
  final pulumi.Input<String?>? connectionName,

  /// The Database Center integration control. Supported values include `ENABLED` and `DISABLED`.
  final pulumi.Input<String?>? databaseCenterIntegration,

  /// The MySQL, PostgreSQL or
  /// SQL Server version to use. Supported values include `MYSQL_5_6`,
  /// `MYSQL_5_7`, `MYSQL_8_0`, `MYSQL_8_4`, `POSTGRES_9_6`,`POSTGRES_10`, `POSTGRES_11`,
  /// `POSTGRES_12`, `POSTGRES_13`, `POSTGRES_14`, `POSTGRES_15`, `POSTGRES_16`, `POSTGRES_17`, `POSTGRES_18`,
  /// `SQLSERVER_2022_STANDARD`, `SQLSERVER_2022_ENTERPRISE`, `SQLSERVER_2022_EXPRESS`,
  /// `SQLSERVER_2022_WEB`, `SQLSERVER_2025_STANDARD`, `SQLSERVER_2025_ENTERPRISE`,
  /// `SQLSERVER_2025_EXPRESS`, `SQLSERVER_2025_WEB`.
  /// [Database Version Policies](https://cloud.google.com/sql/docs/db-versions)
  /// includes an up-to-date reference of supported versions.
  final pulumi.Input<String?>? databaseVersion,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Whether or not to allow the provider to destroy the instance. Unless this field is set to false
  /// in state, a `destroy` or `update` command that deletes the instance will fail. Defaults to `true`.
  ///
  /// &gt; **NOTE:** This flag only protects instances from deletion within Pulumi. To protect your instances from accidental deletion across all surfaces (API, gcloud, Cloud Console and Pulumi), use the API flag `settings.deletion_protection_enabled`.
  final pulumi.Input<bool?>? deletionProtection,

  /// The DNS name of the instance. See [Connect to an instance using Private Service Connect](https://cloud.google.com/sql/docs/mysql/configure-private-service-connect#view-summary-information-cloud-sql-instances-psc-enabled) for more details.
  final pulumi.Input<String?>? dnsName,

  /// The list of DNS names used by this instance. Different connection types for an instance may have different DNS names. DNS names can apply to an individual instance or a cluster of instances.
  final pulumi.Input<List<DatabaseInstanceDnsName>?>? dnsNames,

  /// Enables Confidential Mode on Hyperdisk storage for enhanced security. Only supported on C4A instances.
  final pulumi.Input<bool?>? encryptionConfidentialMode,

  /// The full path to the encryption key used for the CMEK disk encryption.  Setting
  /// up disk encryption currently requires manual steps outside of this provider.
  /// The provided key must be in the same region as the SQL instance.  In order
  /// to use this feature, a special kind of service account must be created and
  /// granted permission on this key.  This step can currently only be done
  /// manually, please see [this step](https://cloud.google.com/sql/docs/mysql/configure-cmek#service-account).
  /// That service account needs the `Cloud KMS &gt; Cloud KMS CryptoKey Encrypter/Decrypter` role on your
  /// key - please see [this step](https://cloud.google.com/sql/docs/mysql/configure-cmek#grantkey).
  final pulumi.Input<String?>? encryptionKeyName,

  /// Whether to enforce the new SQL network architecture.
  /// By default, new Cloud SQL instances created in projects created after August 2021 use the new network architecture.
  /// This follows the gcloud pattern where the flag is an irreversible opt-in.
  /// See [official documentation](https://docs.cloud.google.com/sql/docs/mysql/upgrade-cloud-sql-instance-new-network-architecture#new-arch) for more details.
  final pulumi.Input<bool?>? enforceNewSqlNetworkArchitecture,

  /// The description of final backup. Only set this field when `final_backup_config.enabled` is true.
  final pulumi.Input<String?>? finalBackupDescription,

  /// The first IPv4 address of any type assigned.
  final pulumi.Input<String?>? firstIpAddress,

  /// When this parameter is set to `true`, Cloud SQL instances can perform in-place major version upgrades of read replicas along with the primary instance when `databaseVersion` is updated. This is an input-only field that is not persisted in the API and only takes effect during a major version upgrade.
  final pulumi.Input<bool?>? includeReplicasForMajorVersionUpgrade,

  /// The type of the instance. See [API reference for SqlInstanceType](https://cloud.google.com/sql/docs/mysql/admin-api/rest/v1/instances#SqlInstanceType) for supported values.
  final pulumi.Input<String?>? instanceType,
  final pulumi.Input<List<DatabaseInstanceIpAddress>?>? ipAddresses,

  /// The current software version on the instance. This attribute can not be set during creation. Refer to `availableMaintenanceVersions` attribute to see what `maintenanceVersion` are available for upgrade. When this attribute gets updated, it will cause an instance restart. Setting a `maintenanceVersion` value that is older than the current one on the instance will be ignored.
  final pulumi.Input<String?>? maintenanceVersion,

  /// The name of the existing instance that will
  /// act as the master in the replication setup. Note, this requires the master to
  /// have `binaryLogEnabled` set, as well as existing backups.
  final pulumi.Input<String?>? masterInstanceName,

  /// The name of the instance. If the name is left
  /// blank, the provider will randomly generate one when the instance is first
  /// created. This is done because after a name is used, it cannot be reused for
  /// up to [one week](https://cloud.google.com/sql/docs/delete-instance).
  final pulumi.Input<String?>? name,

  /// For a read pool instance, the number of nodes in the read pool. For read pools with auto scaling enabled, this field is read only.
  final pulumi.Input<int?>? nodeCount,

  /// The pointInTimeRestoreContext needed for performing a point-in-time recovery of an instance managed by Google Cloud Backup and Disaster Recovery. This field will
  /// cause Terraform to trigger the database to restore to a point in time indicated. The configuration is detailed below.
  /// **NOTE:** Restoring from a backup is an imperative action and not recommended via this provider. Adding or modifying this
  /// block during resource creation/update will trigger the restore action after the resource is created/updated.
  final pulumi.Input<DatabaseInstancePointInTimeRestoreContext?>?
  pointInTimeRestoreContext,

  /// The first private (`PRIVATE`) IPv4 address assigned.
  final pulumi.Input<String?>? privateIpAddress,

  /// The ID of the project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// the URI that points to the service attachment of the instance.
  final pulumi.Input<String?>? pscServiceAttachmentLink,

  /// The first public (`PRIMARY`) IPv4 address assigned.
  final pulumi.Input<String?>? publicIpAddress,

  /// The region the instance will sit in. If a region is not provided in the resource definition,
  /// the provider region will be used instead.
  ///
  /// - - -
  final pulumi.Input<String?>? region,

  /// The configuration for replication. The
  /// configuration is detailed below.
  final pulumi.Input<DatabaseInstanceReplicaConfiguration?>?
  replicaConfiguration,

  /// List of replica names. Can be updated.
  final pulumi.Input<List<String>?>? replicaNames,

  /// A primary instance and disaster recovery replica pair. Applicable to MySQL and PostgreSQL. This field can be set if the primary has psaWriteEndpoint set or both the primary and replica are created.
  final pulumi.Input<DatabaseInstanceReplicationCluster?>? replicationCluster,

  /// The context needed to restore the database to a backup run. This field will
  /// cause the provider to trigger the database to restore from the backup run indicated. The configuration is detailed below.
  /// **NOTE:** Restoring from a backup is an imperative action and not recommended via this provider. Adding or modifying this
  /// block during resource creation/update will trigger the restore action after the resource is created/updated.
  final pulumi.Input<DatabaseInstanceRestoreBackupContext?>?
  restoreBackupContext,

  /// Initial root password. Can be updated. Required for MS SQL Server.
  final pulumi.Input<String?>? rootPassword,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// Initial root password. Can be updated. Required for MS SQL Server. **Note**: This property is write-only and will not be read from the API.
  ///
  /// &gt; **Note:** One of `rootPassword` or `rootPasswordWo` can only be set.
  final pulumi.Input<String?>? rootPasswordWo,

  /// Triggers update of `rootPasswordWo` write-only. Increment this value when an update to `rootPasswordWo` is needed. For more info see [updating write-only arguments](https://www.terraform.io/docs/providers/google/guides/using_write_only_arguments.html#updating-write-only-arguments)
  final pulumi.Input<String?>? rootPasswordWoVersion,

  /// The URI of the created resource.
  final pulumi.Input<String?>? selfLink,
  final pulumi.Input<List<DatabaseInstanceServerCaCert>?>? serverCaCerts,

  /// The service account email address assigned to the
  /// instance.
  final pulumi.Input<String?>? serviceAccountEmailAddress,

  /// The settings to use for the database. The
  /// configuration is detailed below. Required if `clone` is not set.
  final pulumi.Input<DatabaseInstanceSettings?>? settings,

  /// When set to `true`, Cloud SQL instances can switch storing point-in-time recovery transaction logs from a data disk to Cloud Storage, freeing up data disk space and enabling longer retention windows. This is an input-only field that is not persisted in the API.
  final pulumi.Input<bool?>? switchTransactionLogsToCloudStorageEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableMaintenanceVersions': ?availableMaintenanceVersions,
      'backupdrBackup': ?backupdrBackup,
      'blueGreenDeployment':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseInstanceBlueGreenDeployment,
            Map<String, dynamic>
          >(blueGreenDeployment, (value) => value.toMap()),
      'clone':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseInstanceClone,
            Map<String, dynamic>
          >(clone, (value) => value.toMap()),
      'connectionName': ?connectionName,
      'databaseCenterIntegration': ?databaseCenterIntegration,
      'databaseVersion': ?databaseVersion,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'dnsName': ?dnsName,
      'dnsNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatabaseInstanceDnsName>,
            List<Map<String, dynamic>>
          >(
            dnsNames,
            (value) =>
                pulumi.Input.encodeList<
                  DatabaseInstanceDnsName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'encryptionConfidentialMode': ?encryptionConfidentialMode,
      'encryptionKeyName': ?encryptionKeyName,
      'enforceNewSqlNetworkArchitecture': ?enforceNewSqlNetworkArchitecture,
      'finalBackupDescription': ?finalBackupDescription,
      'firstIpAddress': ?firstIpAddress,
      'includeReplicasForMajorVersionUpgrade':
          ?includeReplicasForMajorVersionUpgrade,
      'instanceType': ?instanceType,
      'ipAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatabaseInstanceIpAddress>,
            List<Map<String, dynamic>>
          >(
            ipAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  DatabaseInstanceIpAddress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maintenanceVersion': ?maintenanceVersion,
      'masterInstanceName': ?masterInstanceName,
      'name': ?name,
      'nodeCount': ?nodeCount,
      'pointInTimeRestoreContext':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseInstancePointInTimeRestoreContext,
            Map<String, dynamic>
          >(pointInTimeRestoreContext, (value) => value.toMap()),
      'privateIpAddress': ?privateIpAddress,
      'project': ?project,
      'pscServiceAttachmentLink': ?pscServiceAttachmentLink,
      'publicIpAddress': ?publicIpAddress,
      'region': ?region,
      'replicaConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseInstanceReplicaConfiguration,
            Map<String, dynamic>
          >(replicaConfiguration, (value) => value.toMap()),
      'replicaNames': ?replicaNames,
      'replicationCluster':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseInstanceReplicationCluster,
            Map<String, dynamic>
          >(replicationCluster, (value) => value.toMap()),
      'restoreBackupContext':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseInstanceRestoreBackupContext,
            Map<String, dynamic>
          >(restoreBackupContext, (value) => value.toMap()),
      'rootPassword': ?rootPassword,
      'rootPasswordWo': ?rootPasswordWo,
      'rootPasswordWoVersion': ?rootPasswordWoVersion,
      'selfLink': ?selfLink,
      'serverCaCerts':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatabaseInstanceServerCaCert>,
            List<Map<String, dynamic>>
          >(
            serverCaCerts,
            (value) =>
                pulumi.Input.encodeList<
                  DatabaseInstanceServerCaCert,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceAccountEmailAddress': ?serviceAccountEmailAddress,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseInstanceSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'switchTransactionLogsToCloudStorageEnabled':
          ?switchTransactionLogsToCloudStorageEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableMaintenanceVersions: pulumi.decodeOptionalInput(
        map['availableMaintenanceVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      backupdrBackup: pulumi.decodeOptionalInput(
        map['backupdrBackup'],
        pulumi.decodeString,
      ),
      blueGreenDeployment: pulumi.decodeOptionalObjectInput(
        map['blueGreenDeployment'],
        DatabaseInstanceBlueGreenDeployment.fromMap,
      ),
      clone: pulumi.decodeOptionalObjectInput(
        map['clone'],
        DatabaseInstanceClone.fromMap,
      ),
      connectionName: pulumi.decodeOptionalInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      databaseCenterIntegration: pulumi.decodeOptionalInput(
        map['databaseCenterIntegration'],
        pulumi.decodeString,
      ),
      databaseVersion: pulumi.decodeOptionalInput(
        map['databaseVersion'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptionalInput(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      dnsName: pulumi.decodeOptionalInput(map['dnsName'], pulumi.decodeString),
      dnsNames: pulumi.decodeOptionalInput(
        map['dnsNames'],
        (value) =>
            pulumi.decodeObjectList(value, DatabaseInstanceDnsName.fromMap),
      ),
      encryptionConfidentialMode: pulumi.decodeOptionalInput(
        map['encryptionConfidentialMode'],
        pulumi.decodeBool,
      ),
      encryptionKeyName: pulumi.decodeOptionalInput(
        map['encryptionKeyName'],
        pulumi.decodeString,
      ),
      enforceNewSqlNetworkArchitecture: pulumi.decodeOptionalInput(
        map['enforceNewSqlNetworkArchitecture'],
        pulumi.decodeBool,
      ),
      finalBackupDescription: pulumi.decodeOptionalInput(
        map['finalBackupDescription'],
        pulumi.decodeString,
      ),
      firstIpAddress: pulumi.decodeOptionalInput(
        map['firstIpAddress'],
        pulumi.decodeString,
      ),
      includeReplicasForMajorVersionUpgrade: pulumi.decodeOptionalInput(
        map['includeReplicasForMajorVersionUpgrade'],
        pulumi.decodeBool,
      ),
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      ipAddresses: pulumi.decodeOptionalInput(
        map['ipAddresses'],
        (value) =>
            pulumi.decodeObjectList(value, DatabaseInstanceIpAddress.fromMap),
      ),
      maintenanceVersion: pulumi.decodeOptionalInput(
        map['maintenanceVersion'],
        pulumi.decodeString,
      ),
      masterInstanceName: pulumi.decodeOptionalInput(
        map['masterInstanceName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nodeCount: pulumi.decodeOptionalInput(map['nodeCount'], pulumi.decodeInt),
      pointInTimeRestoreContext: pulumi.decodeOptionalObjectInput(
        map['pointInTimeRestoreContext'],
        DatabaseInstancePointInTimeRestoreContext.fromMap,
      ),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pscServiceAttachmentLink: pulumi.decodeOptionalInput(
        map['pscServiceAttachmentLink'],
        pulumi.decodeString,
      ),
      publicIpAddress: pulumi.decodeOptionalInput(
        map['publicIpAddress'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replicaConfiguration: pulumi.decodeOptionalObjectInput(
        map['replicaConfiguration'],
        DatabaseInstanceReplicaConfiguration.fromMap,
      ),
      replicaNames: pulumi.decodeOptionalInput(
        map['replicaNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      replicationCluster: pulumi.decodeOptionalObjectInput(
        map['replicationCluster'],
        DatabaseInstanceReplicationCluster.fromMap,
      ),
      restoreBackupContext: pulumi.decodeOptionalObjectInput(
        map['restoreBackupContext'],
        DatabaseInstanceRestoreBackupContext.fromMap,
      ),
      rootPassword: pulumi.decodeOptionalInput(
        map['rootPassword'],
        pulumi.decodeString,
      ),
      rootPasswordWo: pulumi.decodeOptionalInput(
        map['rootPasswordWo'],
        pulumi.decodeString,
      ),
      rootPasswordWoVersion: pulumi.decodeOptionalInput(
        map['rootPasswordWoVersion'],
        pulumi.decodeString,
      ),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      serverCaCerts: pulumi.decodeOptionalInput(
        map['serverCaCerts'],
        (value) => pulumi.decodeObjectList(
          value,
          DatabaseInstanceServerCaCert.fromMap,
        ),
      ),
      serviceAccountEmailAddress: pulumi.decodeOptionalInput(
        map['serviceAccountEmailAddress'],
        pulumi.decodeString,
      ),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        DatabaseInstanceSettings.fromMap,
      ),
      switchTransactionLogsToCloudStorageEnabled: pulumi.decodeOptionalInput(
        map['switchTransactionLogsToCloudStorageEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}

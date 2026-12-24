// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_database_instances_instance_blue_green_deployment.dart';
import 'get_database_instances_instance_clone.dart';
import 'get_database_instances_instance_dns_name.dart';
import 'get_database_instances_instance_ip_address.dart';
import 'get_database_instances_instance_point_in_time_restore_context.dart';
import 'get_database_instances_instance_replica_configuration.dart';
import 'get_database_instances_instance_replication_cluster.dart';
import 'get_database_instances_instance_restore_backup_context.dart';
import 'get_database_instances_instance_server_ca_cert.dart';
import 'get_database_instances_instance_setting.dart';

class const GetDatabaseInstancesInstance({
  /// Available Maintenance versions.
  required final pulumi.Input<List<String>> availableMaintenanceVersions,

  /// The name of the BackupDR backup to restore from.
  required final pulumi.Input<String> backupdrBackup,

  /// Configuration for Blue-Green Deployment to perform near-zero downtime major version upgrades.
  required final pulumi.Input<
    List<GetDatabaseInstancesInstanceBlueGreenDeployment>
  >
  blueGreenDeployments,

  /// Configuration for creating a new instance as a clone of another instance.
  required final pulumi.Input<List<GetDatabaseInstancesInstanceClone>> clones,

  /// The connection name of the instance to be used in connection strings. For example, when connecting with Cloud SQL Proxy.
  required final pulumi.Input<String> connectionName,

  /// The Database Center integration control.
  required final pulumi.Input<String> databaseCenterIntegration,

  /// To filter out the Cloud SQL instances which are of the specified database version.
  required final pulumi.Input<String> databaseVersion,

  /// Whether Terraform will be prevented from destroying the instance. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'terraform apply' would delete the instance,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  required final pulumi.Input<String> deletionPolicy,

  /// Used to block Terraform from deleting a SQL Instance. Defaults to true.
  required final pulumi.Input<bool> deletionProtection,

  /// The instance-level dns name of the instance for PSC instances or public IP CAS instances.
  required final pulumi.Input<String> dnsName,

  /// The list of DNS names used by this instance. Different connection types for an instance may have different DNS names. DNS names can apply to an individual instance or a cluster of instances.
  required final pulumi.Input<List<GetDatabaseInstancesInstanceDnsName>>
  dnsNames,

  /// Enables Confidential Mode on Hyperdisk storage for enhanced security. Only supported on Zonal C4A PG and MySQL instances.
  required final pulumi.Input<bool> encryptionConfidentialMode,
  required final pulumi.Input<String> encryptionKeyName,

  /// Whether to enforce the new SQL network architecture.
  required final pulumi.Input<bool> enforceNewSqlNetworkArchitecture,

  /// The description of final backup if instance enable create final backup during instance deletion.
  required final pulumi.Input<String> finalBackupDescription,

  /// The first IPv4 address of any type assigned. This is to support accessing the first address in the list in a terraform output when the resource is configured with a count.
  required final pulumi.Input<String> firstIpAddress,

  /// When this parameter is set to true, Cloud SQL instances can perform in-place major version upgrades of read replicas along with the primary instance when 'database_version' is updated. This is an input-only field that is not persisted in the API and only takes effect during a major version upgrade.
  required final pulumi.Input<bool> includeReplicasForMajorVersionUpgrade,

  /// The type of the instance. See https://cloud.google.com/sql/docs/mysql/admin-api/rest/v1/instances#SqlInstanceType for supported values.
  required final pulumi.Input<String> instanceType,
  required final pulumi.Input<List<GetDatabaseInstancesInstanceIpAddress>>
  ipAddresses,

  /// Maintenance version.
  required final pulumi.Input<String> maintenanceVersion,

  /// The name of the instance that will act as the master in the replication setup. Note, this requires the master to have binaryLogEnabled set, as well as existing backups.
  required final pulumi.Input<String> masterInstanceName,

  /// The name of the instance. If the name is left blank, Terraform will randomly generate one when the instance is first created. This is done because after a name is used, it cannot be reused for up to one week.
  required final pulumi.Input<String> name,

  /// For a read pool instance, the number of nodes in the read pool. For read pools with auto scaling enabled, this field is read only.
  required final pulumi.Input<int> nodeCount,

  /// Configuration for creating a new instance using point-in-time-restore from backupdr backup.
  required final pulumi.Input<
    List<GetDatabaseInstancesInstancePointInTimeRestoreContext>
  >
  pointInTimeRestoreContexts,

  /// IPv4 address assigned. This is a workaround for an issue fixed in Terraform 0.12 but also provides a convenient way to access an IP of a specific type without performing filtering in a Terraform config.
  required final pulumi.Input<String> privateIpAddress,

  /// The ID of the project in which the resources belong. If it is not provided, the provider project is used.
  required final pulumi.Input<String> project,

  /// The link to service attachment of PSC instance.
  required final pulumi.Input<String> pscServiceAttachmentLink,

  /// IPv4 address assigned. This is a workaround for an issue fixed in Terraform 0.12 but also provides a convenient way to access an IP of a specific type without performing filtering in a Terraform config.
  required final pulumi.Input<String> publicIpAddress,

  /// To filter out the Cloud SQL instances which are located in the specified region.
  required final pulumi.Input<String> region,

  /// The configuration for replication.
  required final pulumi.Input<
    List<GetDatabaseInstancesInstanceReplicaConfiguration>
  >
  replicaConfigurations,

  /// The replicas of the instance.
  required final pulumi.Input<List<String>> replicaNames,

  /// A primary instance and disaster recovery replica pair. Applicable to MySQL and PostgreSQL. This field can be set if the primary has psaWriteEndpoint set or both the primary and replica are created.
  required final pulumi.Input<
    List<GetDatabaseInstancesInstanceReplicationCluster>
  >
  replicationClusters,
  required final pulumi.Input<
    List<GetDatabaseInstancesInstanceRestoreBackupContext>
  >
  restoreBackupContexts,

  /// Initial root password. Required for MS SQL Server.
  required final pulumi.Input<String> rootPassword,

  /// Initial root password. Required for MS SQL Server.
  /// Note: This property is write-only and will not be read from the API. For more info see [updating write-only arguments](https://www.terraform.io/docs/providers/google/guides/using_write_only_arguments.html#updating-write-only-arguments)
  required final pulumi.Input<String> rootPasswordWo,

  /// Triggers update of rootPasswordWo write-only. For more info see [updating write-only arguments](https://www.terraform.io/docs/providers/google/guides/using_write_only_arguments.html#updating-write-only-arguments)
  required final pulumi.Input<String> rootPasswordWoVersion,

  /// The URI of the created resource.
  required final pulumi.Input<String> selfLink,
  required final pulumi.Input<List<GetDatabaseInstancesInstanceServerCaCert>>
  serverCaCerts,

  /// The service account email address assigned to the instance.
  required final pulumi.Input<String> serviceAccountEmailAddress,

  /// The settings to use for the database. The configuration is detailed below.
  required final pulumi.Input<List<GetDatabaseInstancesInstanceSetting>>
  settings,

  /// When set to true, Cloud SQL instances can switch storing point-in-time recovery transaction logs from a data disk to Cloud Storage, freeing up data disk space and enabling longer retention windows. This is an input-only field that is not persisted in the API.
  required final pulumi.Input<bool> switchTransactionLogsToCloudStorageEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableMaintenanceVersions': availableMaintenanceVersions,
      'backupdrBackup': backupdrBackup,
      'blueGreenDeployments':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstanceBlueGreenDeployment>,
            List<Map<String, dynamic>>
          >(
            blueGreenDeployments,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceBlueGreenDeployment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clones':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstanceClone>,
            List<Map<String, dynamic>>
          >(
            clones,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceClone,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'connectionName': connectionName,
      'databaseCenterIntegration': databaseCenterIntegration,
      'databaseVersion': databaseVersion,
      'deletionPolicy': deletionPolicy,
      'deletionProtection': deletionProtection,
      'dnsName': dnsName,
      'dnsNames':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstanceDnsName>,
            List<Map<String, dynamic>>
          >(
            dnsNames,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceDnsName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'encryptionConfidentialMode': encryptionConfidentialMode,
      'encryptionKeyName': encryptionKeyName,
      'enforceNewSqlNetworkArchitecture': enforceNewSqlNetworkArchitecture,
      'finalBackupDescription': finalBackupDescription,
      'firstIpAddress': firstIpAddress,
      'includeReplicasForMajorVersionUpgrade':
          includeReplicasForMajorVersionUpgrade,
      'instanceType': instanceType,
      'ipAddresses':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstanceIpAddress>,
            List<Map<String, dynamic>>
          >(
            ipAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceIpAddress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maintenanceVersion': maintenanceVersion,
      'masterInstanceName': masterInstanceName,
      'name': name,
      'nodeCount': nodeCount,
      'pointInTimeRestoreContexts':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstancePointInTimeRestoreContext>,
            List<Map<String, dynamic>>
          >(
            pointInTimeRestoreContexts,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstancePointInTimeRestoreContext,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privateIpAddress': privateIpAddress,
      'project': project,
      'pscServiceAttachmentLink': pscServiceAttachmentLink,
      'publicIpAddress': publicIpAddress,
      'region': region,
      'replicaConfigurations':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstanceReplicaConfiguration>,
            List<Map<String, dynamic>>
          >(
            replicaConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceReplicaConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'replicaNames': replicaNames,
      'replicationClusters':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstanceReplicationCluster>,
            List<Map<String, dynamic>>
          >(
            replicationClusters,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceReplicationCluster,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'restoreBackupContexts':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstanceRestoreBackupContext>,
            List<Map<String, dynamic>>
          >(
            restoreBackupContexts,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceRestoreBackupContext,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rootPassword': rootPassword,
      'rootPasswordWo': rootPasswordWo,
      'rootPasswordWoVersion': rootPasswordWoVersion,
      'selfLink': selfLink,
      'serverCaCerts':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstanceServerCaCert>,
            List<Map<String, dynamic>>
          >(
            serverCaCerts,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceServerCaCert,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceAccountEmailAddress': serviceAccountEmailAddress,
      'settings':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstanceSetting>,
            List<Map<String, dynamic>>
          >(
            settings,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'switchTransactionLogsToCloudStorageEnabled':
          switchTransactionLogsToCloudStorageEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableMaintenanceVersions: pulumi.decodeInput(
        map['availableMaintenanceVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      backupdrBackup: pulumi.decodeInput(
        map['backupdrBackup'],
        pulumi.decodeString,
      ),
      blueGreenDeployments: pulumi.decodeInput(
        map['blueGreenDeployments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceBlueGreenDeployment.fromMap,
        ),
      ),
      clones: pulumi.decodeInput(
        map['clones'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceClone.fromMap,
        ),
      ),
      connectionName: pulumi.decodeInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      databaseCenterIntegration: pulumi.decodeInput(
        map['databaseCenterIntegration'],
        pulumi.decodeString,
      ),
      databaseVersion: pulumi.decodeInput(
        map['databaseVersion'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeInput(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      dnsName: pulumi.decodeInput(map['dnsName'], pulumi.decodeString),
      dnsNames: pulumi.decodeInput(
        map['dnsNames'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceDnsName.fromMap,
        ),
      ),
      encryptionConfidentialMode: pulumi.decodeInput(
        map['encryptionConfidentialMode'],
        pulumi.decodeBool,
      ),
      encryptionKeyName: pulumi.decodeInput(
        map['encryptionKeyName'],
        pulumi.decodeString,
      ),
      enforceNewSqlNetworkArchitecture: pulumi.decodeInput(
        map['enforceNewSqlNetworkArchitecture'],
        pulumi.decodeBool,
      ),
      finalBackupDescription: pulumi.decodeInput(
        map['finalBackupDescription'],
        pulumi.decodeString,
      ),
      firstIpAddress: pulumi.decodeInput(
        map['firstIpAddress'],
        pulumi.decodeString,
      ),
      includeReplicasForMajorVersionUpgrade: pulumi.decodeInput(
        map['includeReplicasForMajorVersionUpgrade'],
        pulumi.decodeBool,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      ipAddresses: pulumi.decodeInput(
        map['ipAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceIpAddress.fromMap,
        ),
      ),
      maintenanceVersion: pulumi.decodeInput(
        map['maintenanceVersion'],
        pulumi.decodeString,
      ),
      masterInstanceName: pulumi.decodeInput(
        map['masterInstanceName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nodeCount: pulumi.decodeInput(map['nodeCount'], pulumi.decodeInt),
      pointInTimeRestoreContexts: pulumi.decodeInput(
        map['pointInTimeRestoreContexts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstancePointInTimeRestoreContext.fromMap,
        ),
      ),
      privateIpAddress: pulumi.decodeInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      pscServiceAttachmentLink: pulumi.decodeInput(
        map['pscServiceAttachmentLink'],
        pulumi.decodeString,
      ),
      publicIpAddress: pulumi.decodeInput(
        map['publicIpAddress'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      replicaConfigurations: pulumi.decodeInput(
        map['replicaConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceReplicaConfiguration.fromMap,
        ),
      ),
      replicaNames: pulumi.decodeInput(
        map['replicaNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      replicationClusters: pulumi.decodeInput(
        map['replicationClusters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceReplicationCluster.fromMap,
        ),
      ),
      restoreBackupContexts: pulumi.decodeInput(
        map['restoreBackupContexts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceRestoreBackupContext.fromMap,
        ),
      ),
      rootPassword: pulumi.decodeInput(
        map['rootPassword'],
        pulumi.decodeString,
      ),
      rootPasswordWo: pulumi.decodeInput(
        map['rootPasswordWo'],
        pulumi.decodeString,
      ),
      rootPasswordWoVersion: pulumi.decodeInput(
        map['rootPasswordWoVersion'],
        pulumi.decodeString,
      ),
      selfLink: pulumi.decodeInput(map['selfLink'], pulumi.decodeString),
      serverCaCerts: pulumi.decodeInput(
        map['serverCaCerts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceServerCaCert.fromMap,
        ),
      ),
      serviceAccountEmailAddress: pulumi.decodeInput(
        map['serviceAccountEmailAddress'],
        pulumi.decodeString,
      ),
      settings: pulumi.decodeInput(
        map['settings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceSetting.fromMap,
        ),
      ),
      switchTransactionLogsToCloudStorageEnabled: pulumi.decodeInput(
        map['switchTransactionLogsToCloudStorageEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}

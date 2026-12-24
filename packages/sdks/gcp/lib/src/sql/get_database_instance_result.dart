// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_database_instance_blue_green_deployment.dart';
import 'get_database_instance_clone.dart';
import 'get_database_instance_dns_name.dart';
import 'get_database_instance_ip_address.dart';
import 'get_database_instance_point_in_time_restore_context.dart';
import 'get_database_instance_replica_configuration.dart';
import 'get_database_instance_replication_cluster.dart';
import 'get_database_instance_restore_backup_context.dart';
import 'get_database_instance_server_ca_cert.dart';
import 'get_database_instance_setting.dart';

/// Result data returned by getDatabaseInstance.
class const GetDatabaseInstanceResult({
  final List<String>? availableMaintenanceVersions,
  final String? backupdrBackup,
  final List<GetDatabaseInstanceBlueGreenDeployment>? blueGreenDeployments,
  final List<GetDatabaseInstanceClone>? clones,
  final String? connectionName,
  final String? databaseCenterIntegration,
  final String? databaseVersion,
  final String? deletionPolicy,
  final bool? deletionProtection,
  final String? dnsName,
  final List<GetDatabaseInstanceDnsName>? dnsNames,
  final bool? encryptionConfidentialMode,
  final String? encryptionKeyName,
  final bool? enforceNewSqlNetworkArchitecture,
  final String? finalBackupDescription,
  final String? firstIpAddress,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? includeReplicasForMajorVersionUpgrade,
  final String? instanceType,
  final List<GetDatabaseInstanceIpAddress>? ipAddresses,
  final String? maintenanceVersion,
  final String? masterInstanceName,
  final String? name,
  final int? nodeCount,
  final List<GetDatabaseInstancePointInTimeRestoreContext>?
  pointInTimeRestoreContexts,
  final String? privateIpAddress,
  final String? project,
  final String? pscServiceAttachmentLink,
  final String? publicIpAddress,
  final String? region,
  final List<GetDatabaseInstanceReplicaConfiguration>? replicaConfigurations,
  final List<String>? replicaNames,
  final List<GetDatabaseInstanceReplicationCluster>? replicationClusters,
  final List<GetDatabaseInstanceRestoreBackupContext>? restoreBackupContexts,
  final String? rootPassword,
  final String? rootPasswordWo,
  final String? rootPasswordWoVersion,
  final String? selfLink,
  final List<GetDatabaseInstanceServerCaCert>? serverCaCerts,
  final String? serviceAccountEmailAddress,
  final List<GetDatabaseInstanceSetting>? settings,
  final bool? switchTransactionLogsToCloudStorageEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableMaintenanceVersions': ?availableMaintenanceVersions,
      'backupdrBackup': ?backupdrBackup,
      'blueGreenDeployments': ?switch (blueGreenDeployments) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDatabaseInstanceBlueGreenDeployment,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'clones': ?switch (clones) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDatabaseInstanceClone,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'connectionName': ?connectionName,
      'databaseCenterIntegration': ?databaseCenterIntegration,
      'databaseVersion': ?databaseVersion,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'dnsName': ?dnsName,
      'dnsNames': ?switch (dnsNames) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDatabaseInstanceDnsName,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'encryptionConfidentialMode': ?encryptionConfidentialMode,
      'encryptionKeyName': ?encryptionKeyName,
      'enforceNewSqlNetworkArchitecture': ?enforceNewSqlNetworkArchitecture,
      'finalBackupDescription': ?finalBackupDescription,
      'firstIpAddress': ?firstIpAddress,
      'id': ?id,
      'includeReplicasForMajorVersionUpgrade':
          ?includeReplicasForMajorVersionUpgrade,
      'instanceType': ?instanceType,
      'ipAddresses': ?switch (ipAddresses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDatabaseInstanceIpAddress,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'maintenanceVersion': ?maintenanceVersion,
      'masterInstanceName': ?masterInstanceName,
      'name': ?name,
      'nodeCount': ?nodeCount,
      'pointInTimeRestoreContexts': ?switch (pointInTimeRestoreContexts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDatabaseInstancePointInTimeRestoreContext,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'privateIpAddress': ?privateIpAddress,
      'project': ?project,
      'pscServiceAttachmentLink': ?pscServiceAttachmentLink,
      'publicIpAddress': ?publicIpAddress,
      'region': ?region,
      'replicaConfigurations': ?switch (replicaConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDatabaseInstanceReplicaConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'replicaNames': ?replicaNames,
      'replicationClusters': ?switch (replicationClusters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDatabaseInstanceReplicationCluster,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'restoreBackupContexts': ?switch (restoreBackupContexts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDatabaseInstanceRestoreBackupContext,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'rootPassword': ?rootPassword,
      'rootPasswordWo': ?rootPasswordWo,
      'rootPasswordWoVersion': ?rootPasswordWoVersion,
      'selfLink': ?selfLink,
      'serverCaCerts': ?switch (serverCaCerts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDatabaseInstanceServerCaCert,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'serviceAccountEmailAddress': ?serviceAccountEmailAddress,
      'settings': ?switch (settings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDatabaseInstanceSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'switchTransactionLogsToCloudStorageEnabled':
          ?switchTransactionLogsToCloudStorageEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableMaintenanceVersions: pulumi.decodeOptional(
        map['availableMaintenanceVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      backupdrBackup: pulumi.decodeOptional(
        map['backupdrBackup'],
        pulumi.decodeString,
      ),
      blueGreenDeployments: pulumi.decodeOptional(
        map['blueGreenDeployments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstanceBlueGreenDeployment.fromMap,
        ),
      ),
      clones: pulumi.decodeOptional(
        map['clones'],
        (value) =>
            pulumi.decodeObjectList(value, GetDatabaseInstanceClone.fromMap),
      ),
      connectionName: pulumi.decodeOptional(
        map['connectionName'],
        pulumi.decodeString,
      ),
      databaseCenterIntegration: pulumi.decodeOptional(
        map['databaseCenterIntegration'],
        pulumi.decodeString,
      ),
      databaseVersion: pulumi.decodeOptional(
        map['databaseVersion'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptional(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      dnsName: pulumi.decodeOptional(map['dnsName'], pulumi.decodeString),
      dnsNames: pulumi.decodeOptional(
        map['dnsNames'],
        (value) =>
            pulumi.decodeObjectList(value, GetDatabaseInstanceDnsName.fromMap),
      ),
      encryptionConfidentialMode: pulumi.decodeOptional(
        map['encryptionConfidentialMode'],
        pulumi.decodeBool,
      ),
      encryptionKeyName: pulumi.decodeOptional(
        map['encryptionKeyName'],
        pulumi.decodeString,
      ),
      enforceNewSqlNetworkArchitecture: pulumi.decodeOptional(
        map['enforceNewSqlNetworkArchitecture'],
        pulumi.decodeBool,
      ),
      finalBackupDescription: pulumi.decodeOptional(
        map['finalBackupDescription'],
        pulumi.decodeString,
      ),
      firstIpAddress: pulumi.decodeOptional(
        map['firstIpAddress'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      includeReplicasForMajorVersionUpgrade: pulumi.decodeOptional(
        map['includeReplicasForMajorVersionUpgrade'],
        pulumi.decodeBool,
      ),
      instanceType: pulumi.decodeOptional(
        map['instanceType'],
        pulumi.decodeString,
      ),
      ipAddresses: pulumi.decodeOptional(
        map['ipAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstanceIpAddress.fromMap,
        ),
      ),
      maintenanceVersion: pulumi.decodeOptional(
        map['maintenanceVersion'],
        pulumi.decodeString,
      ),
      masterInstanceName: pulumi.decodeOptional(
        map['masterInstanceName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodeCount: pulumi.decodeOptional(map['nodeCount'], pulumi.decodeInt),
      pointInTimeRestoreContexts: pulumi.decodeOptional(
        map['pointInTimeRestoreContexts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancePointInTimeRestoreContext.fromMap,
        ),
      ),
      privateIpAddress: pulumi.decodeOptional(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pscServiceAttachmentLink: pulumi.decodeOptional(
        map['pscServiceAttachmentLink'],
        pulumi.decodeString,
      ),
      publicIpAddress: pulumi.decodeOptional(
        map['publicIpAddress'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      replicaConfigurations: pulumi.decodeOptional(
        map['replicaConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstanceReplicaConfiguration.fromMap,
        ),
      ),
      replicaNames: pulumi.decodeOptional(
        map['replicaNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      replicationClusters: pulumi.decodeOptional(
        map['replicationClusters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstanceReplicationCluster.fromMap,
        ),
      ),
      restoreBackupContexts: pulumi.decodeOptional(
        map['restoreBackupContexts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstanceRestoreBackupContext.fromMap,
        ),
      ),
      rootPassword: pulumi.decodeOptional(
        map['rootPassword'],
        pulumi.decodeString,
      ),
      rootPasswordWo: pulumi.decodeOptional(
        map['rootPasswordWo'],
        pulumi.decodeString,
      ),
      rootPasswordWoVersion: pulumi.decodeOptional(
        map['rootPasswordWoVersion'],
        pulumi.decodeString,
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      serverCaCerts: pulumi.decodeOptional(
        map['serverCaCerts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstanceServerCaCert.fromMap,
        ),
      ),
      serviceAccountEmailAddress: pulumi.decodeOptional(
        map['serviceAccountEmailAddress'],
        pulumi.decodeString,
      ),
      settings: pulumi.decodeOptional(
        map['settings'],
        (value) =>
            pulumi.decodeObjectList(value, GetDatabaseInstanceSetting.fromMap),
      ),
      switchTransactionLogsToCloudStorageEnabled: pulumi.decodeOptional(
        map['switchTransactionLogsToCloudStorageEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}

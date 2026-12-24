// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authentication_response.dart';
import 'backup_policy_response.dart';
import 'client_connection_response.dart';
import 'dbmendpoint_response.dart';
import 'failover_cluster_response.dart';
import 'migration_response.dart';
import 'monitoring_response.dart';

/// Properties of SqlServerInstance.
class const SqlServerInstancePropertiesResponse({
  /// The role of the SQL Server, based on availability.
  required final pulumi.Input<String> alwaysOnRole,

  /// Authentication related configuration for the SQL Server Instance.
  final pulumi.Input<AuthenticationResponse?>? authentication,

  /// Status of Azure Defender.
  required final pulumi.Input<String> azureDefenderStatus,

  /// Timestamp of last Azure Defender status update.
  required final pulumi.Input<String> azureDefenderStatusLastUpdated,

  /// The backup profile for the SQL server.
  final pulumi.Input<BackupPolicyResponse?>? backupPolicy,

  /// Client connection related configuration.
  final pulumi.Input<ClientConnectionResponse?>? clientConnection,

  /// SQL Server collation.
  required final pulumi.Input<String> collation,

  /// ARM Resource id of the container resource (Azure Arc for Servers).
  required final pulumi.Input<String> containerResourceId,

  /// The number of total cores of the Operating System Environment (OSE) hosting the SQL Server instance.
  final pulumi.Input<String?>? cores,

  /// The time when the resource was created.
  required final pulumi.Input<String> createTime,

  /// SQL Server current version.
  required final pulumi.Input<String> currentVersion,

  /// Database mirroring endpoint related properties.
  final pulumi.Input<DBMEndpointResponse?>? databaseMirroringEndpoint,

  /// Indicates whether database master key exists in SQL Server.
  required final pulumi.Input<bool> dbMasterKeyExists,

  /// SQL Server edition.
  final pulumi.Input<String?>? edition,

  /// Failover Cluster Instance properties.
  final pulumi.Input<FailoverClusterResponse?>? failoverCluster,

  /// Type of host for Azure Arc SQL Server
  final pulumi.Input<String?>? hostType,

  /// SQL Server instance name.
  final pulumi.Input<String?>? instanceName,

  /// Indicates whether DigiCert PKI root-authority certificate (trusted by Azure) exists in SQL Server and trusted for Azure database.windows.net domains.
  required final pulumi.Input<bool> isDigiCertPkiCertTrustConfigured,

  /// Indicates whether always On availability groups is enabled in SQL Server.
  required final pulumi.Input<bool> isHadrEnabled,

  /// Indicates whether Microsoft PKI root-authority certificate (trusted by Azure) exists in SQL Server and trusted for Azure database.windows.net domains.
  required final pulumi.Input<bool> isMicrosoftPkiCertTrustConfigured,

  /// The time when last successful inventory upload was performed.
  required final pulumi.Input<String> lastInventoryUploadTime,

  /// The time when last successful usage upload was performed.
  required final pulumi.Input<String> lastUsageUploadTime,

  /// SQL Server license type.
  required final pulumi.Input<String> licenseType,

  /// max server memory (MB) value configured for this instance.
  required final pulumi.Input<double> maxServerMemoryMB,

  /// Migration related configuration.
  final pulumi.Input<MigrationResponse?>? migration,

  /// The monitoring configuration.
  final pulumi.Input<MonitoringResponse?>? monitoring,

  /// SQL Server update level.
  required final pulumi.Input<String> patchLevel,

  /// SQL Server product ID.
  required final pulumi.Input<String> productId,

  /// The provisioning state of the Arc-enabled SQL Server resource.
  required final pulumi.Input<String> provisioningState,

  /// Indicates if the resource represents a SQL Server engine or a SQL Server component service installed on the host.
  final pulumi.Input<String?>? serviceType,

  /// The cloud connectivity status.
  required final pulumi.Input<String> status,

  /// Dynamic TCP ports used by SQL Server.
  required final pulumi.Input<String> tcpDynamicPorts,

  /// Static TCP ports used by SQL Server.
  required final pulumi.Input<String> tcpStaticPorts,

  /// An array of integers, where each value represents the enabled trace flags in SQL Server.
  required final pulumi.Input<List<int>> traceFlags,

  /// Upgrade Action for this resource is locked until it expires. The Expiration time indicated by this value. It is not locked when it is empty.
  final pulumi.Input<String?>? upgradeLockedUntil,

  /// The number of logical processors used by the SQL Server instance.
  required final pulumi.Input<String> vCore,

  /// SQL Server version.
  final pulumi.Input<String?>? version,

  /// The unique ID of the hybrid machine that this resource belongs to.
  required final pulumi.Input<String> vmId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alwaysOnRole': alwaysOnRole,
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            AuthenticationResponse,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'azureDefenderStatus': azureDefenderStatus,
      'azureDefenderStatusLastUpdated': azureDefenderStatusLastUpdated,
      'backupPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            BackupPolicyResponse,
            Map<String, dynamic>
          >(backupPolicy, (value) => value.toMap()),
      'clientConnection':
          ?pulumi.Input.mapOptionalInputValue<
            ClientConnectionResponse,
            Map<String, dynamic>
          >(clientConnection, (value) => value.toMap()),
      'collation': collation,
      'containerResourceId': containerResourceId,
      'cores': ?cores,
      'createTime': createTime,
      'currentVersion': currentVersion,
      'databaseMirroringEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            DBMEndpointResponse,
            Map<String, dynamic>
          >(databaseMirroringEndpoint, (value) => value.toMap()),
      'dbMasterKeyExists': dbMasterKeyExists,
      'edition': ?edition,
      'failoverCluster':
          ?pulumi.Input.mapOptionalInputValue<
            FailoverClusterResponse,
            Map<String, dynamic>
          >(failoverCluster, (value) => value.toMap()),
      'hostType': ?hostType,
      'instanceName': ?instanceName,
      'isDigiCertPkiCertTrustConfigured': isDigiCertPkiCertTrustConfigured,
      'isHadrEnabled': isHadrEnabled,
      'isMicrosoftPkiCertTrustConfigured': isMicrosoftPkiCertTrustConfigured,
      'lastInventoryUploadTime': lastInventoryUploadTime,
      'lastUsageUploadTime': lastUsageUploadTime,
      'licenseType': licenseType,
      'maxServerMemoryMB': maxServerMemoryMB,
      'migration':
          ?pulumi.Input.mapOptionalInputValue<
            MigrationResponse,
            Map<String, dynamic>
          >(migration, (value) => value.toMap()),
      'monitoring':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringResponse,
            Map<String, dynamic>
          >(monitoring, (value) => value.toMap()),
      'patchLevel': patchLevel,
      'productId': productId,
      'provisioningState': provisioningState,
      'serviceType': ?serviceType,
      'status': status,
      'tcpDynamicPorts': tcpDynamicPorts,
      'tcpStaticPorts': tcpStaticPorts,
      'traceFlags': traceFlags,
      'upgradeLockedUntil': ?upgradeLockedUntil,
      'vCore': vCore,
      'version': ?version,
      'vmId': vmId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alwaysOnRole: pulumi.decodeInput(
        map['alwaysOnRole'],
        pulumi.decodeString,
      ),
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        AuthenticationResponse.fromMap,
      ),
      azureDefenderStatus: pulumi.decodeInput(
        map['azureDefenderStatus'],
        pulumi.decodeString,
      ),
      azureDefenderStatusLastUpdated: pulumi.decodeInput(
        map['azureDefenderStatusLastUpdated'],
        pulumi.decodeString,
      ),
      backupPolicy: pulumi.decodeOptionalObjectInput(
        map['backupPolicy'],
        BackupPolicyResponse.fromMap,
      ),
      clientConnection: pulumi.decodeOptionalObjectInput(
        map['clientConnection'],
        ClientConnectionResponse.fromMap,
      ),
      collation: pulumi.decodeInput(map['collation'], pulumi.decodeString),
      containerResourceId: pulumi.decodeInput(
        map['containerResourceId'],
        pulumi.decodeString,
      ),
      cores: pulumi.decodeOptionalInput(map['cores'], pulumi.decodeString),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      currentVersion: pulumi.decodeInput(
        map['currentVersion'],
        pulumi.decodeString,
      ),
      databaseMirroringEndpoint: pulumi.decodeOptionalObjectInput(
        map['databaseMirroringEndpoint'],
        DBMEndpointResponse.fromMap,
      ),
      dbMasterKeyExists: pulumi.decodeInput(
        map['dbMasterKeyExists'],
        pulumi.decodeBool,
      ),
      edition: pulumi.decodeOptionalInput(map['edition'], pulumi.decodeString),
      failoverCluster: pulumi.decodeOptionalObjectInput(
        map['failoverCluster'],
        FailoverClusterResponse.fromMap,
      ),
      hostType: pulumi.decodeOptionalInput(
        map['hostType'],
        pulumi.decodeString,
      ),
      instanceName: pulumi.decodeOptionalInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      isDigiCertPkiCertTrustConfigured: pulumi.decodeInput(
        map['isDigiCertPkiCertTrustConfigured'],
        pulumi.decodeBool,
      ),
      isHadrEnabled: pulumi.decodeInput(
        map['isHadrEnabled'],
        pulumi.decodeBool,
      ),
      isMicrosoftPkiCertTrustConfigured: pulumi.decodeInput(
        map['isMicrosoftPkiCertTrustConfigured'],
        pulumi.decodeBool,
      ),
      lastInventoryUploadTime: pulumi.decodeInput(
        map['lastInventoryUploadTime'],
        pulumi.decodeString,
      ),
      lastUsageUploadTime: pulumi.decodeInput(
        map['lastUsageUploadTime'],
        pulumi.decodeString,
      ),
      licenseType: pulumi.decodeInput(map['licenseType'], pulumi.decodeString),
      maxServerMemoryMB: pulumi.decodeInput(
        map['maxServerMemoryMB'],
        pulumi.decodeNumber,
      ),
      migration: pulumi.decodeOptionalObjectInput(
        map['migration'],
        MigrationResponse.fromMap,
      ),
      monitoring: pulumi.decodeOptionalObjectInput(
        map['monitoring'],
        MonitoringResponse.fromMap,
      ),
      patchLevel: pulumi.decodeInput(map['patchLevel'], pulumi.decodeString),
      productId: pulumi.decodeInput(map['productId'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serviceType: pulumi.decodeOptionalInput(
        map['serviceType'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      tcpDynamicPorts: pulumi.decodeInput(
        map['tcpDynamicPorts'],
        pulumi.decodeString,
      ),
      tcpStaticPorts: pulumi.decodeInput(
        map['tcpStaticPorts'],
        pulumi.decodeString,
      ),
      traceFlags: pulumi.decodeInput(
        map['traceFlags'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      upgradeLockedUntil: pulumi.decodeOptionalInput(
        map['upgradeLockedUntil'],
        pulumi.decodeString,
      ),
      vCore: pulumi.decodeInput(map['vCore'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      vmId: pulumi.decodeInput(map['vmId'], pulumi.decodeString),
    );
  }
}

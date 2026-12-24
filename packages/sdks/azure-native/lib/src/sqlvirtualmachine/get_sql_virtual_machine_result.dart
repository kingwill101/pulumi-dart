// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assessment_settings_response.dart';
import 'auto_backup_settings_response.dart';
import 'auto_patching_settings_response.dart';
import 'key_vault_credential_settings_response.dart';
import 'resource_identity_response.dart';
import 'server_configurations_management_settings_response.dart';
import 'storage_configuration_settings_response.dart';
import 'system_data_response.dart';
import 'troubleshooting_status_response.dart';
import 'virtual_machine_identity_response.dart';
import 'wsfc_domain_credentials_response.dart';

/// Result data returned by getSqlVirtualMachine.
class GetSqlVirtualMachineResult {
  /// Additional VM Patching solution enabled on the Virtual Machine
  final String? additionalVmPatch;

  /// SQL best practices Assessment Settings.
  final AssessmentSettingsResponse? assessmentSettings;

  /// Auto backup settings for SQL Server.
  final AutoBackupSettingsResponse? autoBackupSettings;

  /// Auto patching settings for applying critical security updates to SQL virtual machine.
  final AutoPatchingSettingsResponse? autoPatchingSettings;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Enable automatic upgrade of Sql IaaS extension Agent.
  final bool? enableAutomaticUpgrade;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// DO NOT USE. This value will be deprecated. Azure Active Directory identity of the server.
  final ResourceIdentityResponse? identity;

  /// Key vault credential settings.
  final KeyVaultCredentialSettingsResponse? keyVaultCredentialSettings;

  /// SQL IaaS Agent least privilege mode.
  final String? leastPrivilegeMode;

  /// The geo-location where the resource lives
  final String? location;

  /// The name of the resource
  final String? name;

  /// Operating System of the current SQL Virtual Machine.
  final String? osType;

  /// Provisioning state to track the async operation status.
  final String? provisioningState;

  /// SQL Server configuration management settings.
  final ServerConfigurationsManagementSettingsResponse?
  serverConfigurationsManagementSettings;

  /// SQL image offer. Examples include SQL2016-WS2016, SQL2017-WS2016.
  final String? sqlImageOffer;

  /// SQL Server edition type.
  final String? sqlImageSku;

  /// SQL Server Management type. NOTE: This parameter is not used anymore. API will automatically detect the Sql Management, refrain from using it.
  final String? sqlManagement;

  /// SQL Server license type.
  final String? sqlServerLicenseType;

  /// ARM resource id of the SQL virtual machine group this SQL virtual machine is or will be part of.
  final String? sqlVirtualMachineGroupResourceId;

  /// Storage Configuration Settings.
  final StorageConfigurationSettingsResponse? storageConfigurationSettings;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// Troubleshooting status
  final TroubleshootingStatusResponse? troubleshootingStatus;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Virtual Machine Identity details used for Sql IaaS extension configurations.
  final VirtualMachineIdentityResponse? virtualMachineIdentitySettings;

  /// ARM Resource id of underlying virtual machine created from SQL marketplace image.
  final String? virtualMachineResourceId;

  /// Domain credentials for setting up Windows Server Failover Cluster for SQL availability group.
  final WsfcDomainCredentialsResponse? wsfcDomainCredentials;

  /// Domain credentials for setting up Windows Server Failover Cluster for SQL availability group.
  final String? wsfcStaticIp;

  /// Creates a new [GetSqlVirtualMachineResult].
  /// [additionalVmPatch] Additional VM Patching solution enabled on the Virtual Machine
  /// [assessmentSettings] SQL best practices Assessment Settings.
  /// [autoBackupSettings] Auto backup settings for SQL Server.
  /// [autoPatchingSettings] Auto patching settings for applying critical security updates to SQL virtual machine.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [enableAutomaticUpgrade] Enable automatic upgrade of Sql IaaS extension Agent.
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [identity] DO NOT USE. This value will be deprecated. Azure Active Directory identity of the server.
  /// [keyVaultCredentialSettings] Key vault credential settings.
  /// [leastPrivilegeMode] SQL IaaS Agent least privilege mode.
  /// [location] The geo-location where the resource lives
  /// [name] The name of the resource
  /// [osType] Operating System of the current SQL Virtual Machine.
  /// [provisioningState] Provisioning state to track the async operation status.
  /// [serverConfigurationsManagementSettings] SQL Server configuration management settings.
  /// [sqlImageOffer] SQL image offer. Examples include SQL2016-WS2016, SQL2017-WS2016.
  /// [sqlImageSku] SQL Server edition type.
  /// [sqlManagement] SQL Server Management type. NOTE: This parameter is not used anymore. API will automatically detect the Sql Management, refrain from using it.
  /// [sqlServerLicenseType] SQL Server license type.
  /// [sqlVirtualMachineGroupResourceId] ARM resource id of the SQL virtual machine group this SQL virtual machine is or will be part of.
  /// [storageConfigurationSettings] Storage Configuration Settings.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [troubleshootingStatus] Troubleshooting status
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [virtualMachineIdentitySettings] Virtual Machine Identity details used for Sql IaaS extension configurations.
  /// [virtualMachineResourceId] ARM Resource id of underlying virtual machine created from SQL marketplace image.
  /// [wsfcDomainCredentials] Domain credentials for setting up Windows Server Failover Cluster for SQL availability group.
  /// [wsfcStaticIp] Domain credentials for setting up Windows Server Failover Cluster for SQL availability group.
  new({
    this.additionalVmPatch,
    this.assessmentSettings,
    this.autoBackupSettings,
    this.autoPatchingSettings,
    this.azureApiVersion,
    bool? enableAutomaticUpgrade,
    this.id,
    this.identity,
    this.keyVaultCredentialSettings,
    String? leastPrivilegeMode,
    this.location,
    this.name,
    this.osType,
    this.provisioningState,
    this.serverConfigurationsManagementSettings,
    this.sqlImageOffer,
    this.sqlImageSku,
    this.sqlManagement,
    this.sqlServerLicenseType,
    this.sqlVirtualMachineGroupResourceId,
    this.storageConfigurationSettings,
    this.systemData,
    this.tags,
    this.troubleshootingStatus,
    this.type,
    this.virtualMachineIdentitySettings,
    this.virtualMachineResourceId,
    this.wsfcDomainCredentials,
    this.wsfcStaticIp,
  }) : enableAutomaticUpgrade = enableAutomaticUpgrade ?? false,
       leastPrivilegeMode = leastPrivilegeMode ?? 'NotSet';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalVmPatch': ?additionalVmPatch,
      'assessmentSettings': ?assessmentSettings?.toMap(),
      'autoBackupSettings': ?autoBackupSettings?.toMap(),
      'autoPatchingSettings': ?autoPatchingSettings?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'enableAutomaticUpgrade': ?enableAutomaticUpgrade,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'keyVaultCredentialSettings': ?keyVaultCredentialSettings?.toMap(),
      'leastPrivilegeMode': ?leastPrivilegeMode,
      'location': ?location,
      'name': ?name,
      'osType': ?osType,
      'provisioningState': ?provisioningState,
      'serverConfigurationsManagementSettings':
          ?serverConfigurationsManagementSettings?.toMap(),
      'sqlImageOffer': ?sqlImageOffer,
      'sqlImageSku': ?sqlImageSku,
      'sqlManagement': ?sqlManagement,
      'sqlServerLicenseType': ?sqlServerLicenseType,
      'sqlVirtualMachineGroupResourceId': ?sqlVirtualMachineGroupResourceId,
      'storageConfigurationSettings': ?storageConfigurationSettings?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'troubleshootingStatus': ?troubleshootingStatus?.toMap(),
      'type': ?type,
      'virtualMachineIdentitySettings': ?virtualMachineIdentitySettings
          ?.toMap(),
      'virtualMachineResourceId': ?virtualMachineResourceId,
      'wsfcDomainCredentials': ?wsfcDomainCredentials?.toMap(),
      'wsfcStaticIp': ?wsfcStaticIp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalVmPatch: pulumi.decodeOptional(
        map['additionalVmPatch'],
        pulumi.decodeString,
      ),
      assessmentSettings: pulumi.decodeNullableObject(
        map['assessmentSettings'],
        AssessmentSettingsResponse.fromMap,
      ),
      autoBackupSettings: pulumi.decodeNullableObject(
        map['autoBackupSettings'],
        AutoBackupSettingsResponse.fromMap,
      ),
      autoPatchingSettings: pulumi.decodeNullableObject(
        map['autoPatchingSettings'],
        AutoPatchingSettingsResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      enableAutomaticUpgrade: pulumi.decodeOptional(
        map['enableAutomaticUpgrade'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ResourceIdentityResponse.fromMap,
      ),
      keyVaultCredentialSettings: pulumi.decodeNullableObject(
        map['keyVaultCredentialSettings'],
        KeyVaultCredentialSettingsResponse.fromMap,
      ),
      leastPrivilegeMode: pulumi.decodeOptional(
        map['leastPrivilegeMode'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      osType: pulumi.decodeOptional(map['osType'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serverConfigurationsManagementSettings: pulumi.decodeNullableObject(
        map['serverConfigurationsManagementSettings'],
        ServerConfigurationsManagementSettingsResponse.fromMap,
      ),
      sqlImageOffer: pulumi.decodeOptional(
        map['sqlImageOffer'],
        pulumi.decodeString,
      ),
      sqlImageSku: pulumi.decodeOptional(
        map['sqlImageSku'],
        pulumi.decodeString,
      ),
      sqlManagement: pulumi.decodeOptional(
        map['sqlManagement'],
        pulumi.decodeString,
      ),
      sqlServerLicenseType: pulumi.decodeOptional(
        map['sqlServerLicenseType'],
        pulumi.decodeString,
      ),
      sqlVirtualMachineGroupResourceId: pulumi.decodeOptional(
        map['sqlVirtualMachineGroupResourceId'],
        pulumi.decodeString,
      ),
      storageConfigurationSettings: pulumi.decodeNullableObject(
        map['storageConfigurationSettings'],
        StorageConfigurationSettingsResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      troubleshootingStatus: pulumi.decodeNullableObject(
        map['troubleshootingStatus'],
        TroubleshootingStatusResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualMachineIdentitySettings: pulumi.decodeNullableObject(
        map['virtualMachineIdentitySettings'],
        VirtualMachineIdentityResponse.fromMap,
      ),
      virtualMachineResourceId: pulumi.decodeOptional(
        map['virtualMachineResourceId'],
        pulumi.decodeString,
      ),
      wsfcDomainCredentials: pulumi.decodeNullableObject(
        map['wsfcDomainCredentials'],
        WsfcDomainCredentialsResponse.fromMap,
      ),
      wsfcStaticIp: pulumi.decodeOptional(
        map['wsfcStaticIp'],
        pulumi.decodeString,
      ),
    );
  }
}

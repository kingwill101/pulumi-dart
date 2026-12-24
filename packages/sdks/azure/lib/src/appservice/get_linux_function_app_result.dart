// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_linux_function_app_auth_setting.dart';
import 'get_linux_function_app_auth_settings_v2.dart';
import 'get_linux_function_app_backup.dart';
import 'get_linux_function_app_connection_string.dart';
import 'get_linux_function_app_identity.dart';
import 'get_linux_function_app_site_config.dart';
import 'get_linux_function_app_site_credential.dart';
import 'get_linux_function_app_sticky_setting.dart';

/// Result data returned by getLinuxFunctionApp.
class const GetLinuxFunctionAppResult({
  /// A map of key-value pairs for [App Settings](https://docs.microsoft.com/azure/azure-functions/functions-app-settings) and custom values.
  final Map<String, String>? appSettings,

  /// A `authSettings` block as defined below.
  final List<GetLinuxFunctionAppAuthSetting>? authSettings,

  /// A `authSettingsV2` block as defined below.
  final List<GetLinuxFunctionAppAuthSettingsV2>? authSettingsV2s,

  /// The current availability state. Possible values are `Normal`, `Limited`, and `DisasterRecoveryMode`.
  final String? availability,

  /// A `backup` block as defined below.
  final List<GetLinuxFunctionAppBackup>? backups,

  /// Is built in logging enabled?
  final bool? builtinLoggingEnabled,

  /// Are Client Certificates enabled?
  final bool? clientCertificateEnabled,

  /// Paths to exclude when using client certificates, separated by ;
  final String? clientCertificateExclusionPaths,

  /// The mode of the Function App's client certificates requirement for incoming requests.
  final String? clientCertificateMode,

  /// A `connectionString` blocks as defined below.
  final List<GetLinuxFunctionAppConnectionString>? connectionStrings,

  /// Are the settings for linking the Function App to storage suppressed?
  final bool? contentShareForceDisabled,

  /// The identifier used by App Service to perform domain ownership verification via DNS TXT record.
  final String? customDomainVerificationId,

  /// The amount of memory in gigabyte-seconds that your application is allowed to consume per day.
  final int? dailyMemoryTimeQuota,

  /// The default hostname of the Linux Function App.
  final String? defaultHostname,

  /// Is this backup job enabled?
  final bool? enabled,

  /// Are the default FTP Basic Authentication publishing credentials enabled.
  final bool? ftpPublishBasicAuthenticationEnabled,

  /// The runtime version associated with the Function App.
  final String? functionsExtensionVersion,

  /// The ID of the App Service Environment used by Function App.
  final String? hostingEnvironmentId,

  /// Can the Function App only be accessed via HTTPS?
  final bool? httpsOnly,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A `identity` block as defined below.
  final List<GetLinuxFunctionAppIdentity>? identities,

  /// The Kind value for this Linux Function App.
  final String? kind,

  /// The Azure Region where the Linux Function App exists.
  final String? location,

  /// The Site Credentials Username used for publishing.
  final String? name,

  /// A list of outbound IP addresses. For example `["52.23.25.3", "52.143.43.12"]`
  final List<String>? outboundIpAddressLists,

  /// A comma separated list of outbound IP addresses as a string. For example `52.23.25.3,52.143.43.12`.
  final String? outboundIpAddresses,

  /// A list of possible outbound IP addresses, not all of which are necessarily in use. This is a superset of `outboundIpAddressList`. For example `["52.23.25.3", "52.143.43.12"]`.
  final List<String>? possibleOutboundIpAddressLists,

  /// A comma separated list of possible outbound IP addresses as a string. For example `52.23.25.3,52.143.43.12,52.143.43.17`. This is a superset of `outboundIpAddresses`.
  final String? possibleOutboundIpAddresses,

  /// Is Public Network Access enabled for this Linux Function App.
  final bool? publicNetworkAccessEnabled,
  final String? resourceGroupName,

  /// The ID of the App Service Plan within which this Function App has been created.
  final String? servicePlanId,

  /// A `siteConfig` block as defined below.
  final List<GetLinuxFunctionAppSiteConfig>? siteConfigs,

  /// A `siteCredential` block as defined below.
  final List<GetLinuxFunctionAppSiteCredential>? siteCredentials,

  /// A `stickySettings` block as defined below.
  final List<GetLinuxFunctionAppStickySetting>? stickySettings,

  /// The access key used to access the backend storage account for the Function App.
  final String? storageAccountAccessKey,

  /// The backend storage account name used by this Function App.
  final String? storageAccountName,

  /// The Key Vault Secret ID, including version, that contains the Connection String to connect to the storage account for this Function App.
  final String? storageKeyVaultSecretId,

  /// Does the Function App use Managed Identity to access the storage account?
  final bool? storageUsesManagedIdentity,

  /// A mapping of tags which are assigned to the Linux Function App.
  final Map<String, String>? tags,

  /// The current usage state. Possible values are `Normal` and `Exceeded`.
  final String? usage,

  /// Whether backup and restore operations over the linked virtual network are enabled.
  final bool? virtualNetworkBackupRestoreEnabled,

  /// The Virtual Network Subnet ID used for this IP Restriction.
  final String? virtualNetworkSubnetId,

  /// Are the default WebDeploy Basic Authentication publishing credentials enabled.
  final bool? webdeployPublishBasicAuthenticationEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appSettings': ?appSettings,
      'authSettings': ?switch (authSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLinuxFunctionAppAuthSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'authSettingsV2s': ?switch (authSettingsV2s) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLinuxFunctionAppAuthSettingsV2,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'availability': ?availability,
      'backups': ?switch (backups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLinuxFunctionAppBackup,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'builtinLoggingEnabled': ?builtinLoggingEnabled,
      'clientCertificateEnabled': ?clientCertificateEnabled,
      'clientCertificateExclusionPaths': ?clientCertificateExclusionPaths,
      'clientCertificateMode': ?clientCertificateMode,
      'connectionStrings': ?switch (connectionStrings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLinuxFunctionAppConnectionString,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'contentShareForceDisabled': ?contentShareForceDisabled,
      'customDomainVerificationId': ?customDomainVerificationId,
      'dailyMemoryTimeQuota': ?dailyMemoryTimeQuota,
      'defaultHostname': ?defaultHostname,
      'enabled': ?enabled,
      'ftpPublishBasicAuthenticationEnabled':
          ?ftpPublishBasicAuthenticationEnabled,
      'functionsExtensionVersion': ?functionsExtensionVersion,
      'hostingEnvironmentId': ?hostingEnvironmentId,
      'httpsOnly': ?httpsOnly,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLinuxFunctionAppIdentity,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'outboundIpAddressLists': ?outboundIpAddressLists,
      'outboundIpAddresses': ?outboundIpAddresses,
      'possibleOutboundIpAddressLists': ?possibleOutboundIpAddressLists,
      'possibleOutboundIpAddresses': ?possibleOutboundIpAddresses,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'resourceGroupName': ?resourceGroupName,
      'servicePlanId': ?servicePlanId,
      'siteConfigs': ?switch (siteConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLinuxFunctionAppSiteConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'siteCredentials': ?switch (siteCredentials) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLinuxFunctionAppSiteCredential,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'stickySettings': ?switch (stickySettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLinuxFunctionAppStickySetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'storageAccountAccessKey': ?storageAccountAccessKey,
      'storageAccountName': ?storageAccountName,
      'storageKeyVaultSecretId': ?storageKeyVaultSecretId,
      'storageUsesManagedIdentity': ?storageUsesManagedIdentity,
      'tags': ?tags,
      'usage': ?usage,
      'virtualNetworkBackupRestoreEnabled': ?virtualNetworkBackupRestoreEnabled,
      'virtualNetworkSubnetId': ?virtualNetworkSubnetId,
      'webdeployPublishBasicAuthenticationEnabled':
          ?webdeployPublishBasicAuthenticationEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appSettings: pulumi.decodeOptional(
        map['appSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      authSettings: pulumi.decodeOptional(
        map['authSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxFunctionAppAuthSetting.fromMap,
        ),
      ),
      authSettingsV2s: pulumi.decodeOptional(
        map['authSettingsV2s'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxFunctionAppAuthSettingsV2.fromMap,
        ),
      ),
      availability: pulumi.decodeOptional(
        map['availability'],
        pulumi.decodeString,
      ),
      backups: pulumi.decodeOptional(
        map['backups'],
        (value) =>
            pulumi.decodeObjectList(value, GetLinuxFunctionAppBackup.fromMap),
      ),
      builtinLoggingEnabled: pulumi.decodeOptional(
        map['builtinLoggingEnabled'],
        pulumi.decodeBool,
      ),
      clientCertificateEnabled: pulumi.decodeOptional(
        map['clientCertificateEnabled'],
        pulumi.decodeBool,
      ),
      clientCertificateExclusionPaths: pulumi.decodeOptional(
        map['clientCertificateExclusionPaths'],
        pulumi.decodeString,
      ),
      clientCertificateMode: pulumi.decodeOptional(
        map['clientCertificateMode'],
        pulumi.decodeString,
      ),
      connectionStrings: pulumi.decodeOptional(
        map['connectionStrings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxFunctionAppConnectionString.fromMap,
        ),
      ),
      contentShareForceDisabled: pulumi.decodeOptional(
        map['contentShareForceDisabled'],
        pulumi.decodeBool,
      ),
      customDomainVerificationId: pulumi.decodeOptional(
        map['customDomainVerificationId'],
        pulumi.decodeString,
      ),
      dailyMemoryTimeQuota: pulumi.decodeOptional(
        map['dailyMemoryTimeQuota'],
        pulumi.decodeInt,
      ),
      defaultHostname: pulumi.decodeOptional(
        map['defaultHostname'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      ftpPublishBasicAuthenticationEnabled: pulumi.decodeOptional(
        map['ftpPublishBasicAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
      functionsExtensionVersion: pulumi.decodeOptional(
        map['functionsExtensionVersion'],
        pulumi.decodeString,
      ),
      hostingEnvironmentId: pulumi.decodeOptional(
        map['hostingEnvironmentId'],
        pulumi.decodeString,
      ),
      httpsOnly: pulumi.decodeOptional(map['httpsOnly'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) =>
            pulumi.decodeObjectList(value, GetLinuxFunctionAppIdentity.fromMap),
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outboundIpAddressLists: pulumi.decodeOptional(
        map['outboundIpAddressLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      outboundIpAddresses: pulumi.decodeOptional(
        map['outboundIpAddresses'],
        pulumi.decodeString,
      ),
      possibleOutboundIpAddressLists: pulumi.decodeOptional(
        map['possibleOutboundIpAddressLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      possibleOutboundIpAddresses: pulumi.decodeOptional(
        map['possibleOutboundIpAddresses'],
        pulumi.decodeString,
      ),
      publicNetworkAccessEnabled: pulumi.decodeOptional(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      servicePlanId: pulumi.decodeOptional(
        map['servicePlanId'],
        pulumi.decodeString,
      ),
      siteConfigs: pulumi.decodeOptional(
        map['siteConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxFunctionAppSiteConfig.fromMap,
        ),
      ),
      siteCredentials: pulumi.decodeOptional(
        map['siteCredentials'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxFunctionAppSiteCredential.fromMap,
        ),
      ),
      stickySettings: pulumi.decodeOptional(
        map['stickySettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxFunctionAppStickySetting.fromMap,
        ),
      ),
      storageAccountAccessKey: pulumi.decodeOptional(
        map['storageAccountAccessKey'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeOptional(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
      storageKeyVaultSecretId: pulumi.decodeOptional(
        map['storageKeyVaultSecretId'],
        pulumi.decodeString,
      ),
      storageUsesManagedIdentity: pulumi.decodeOptional(
        map['storageUsesManagedIdentity'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      usage: pulumi.decodeOptional(map['usage'], pulumi.decodeString),
      virtualNetworkBackupRestoreEnabled: pulumi.decodeOptional(
        map['virtualNetworkBackupRestoreEnabled'],
        pulumi.decodeBool,
      ),
      virtualNetworkSubnetId: pulumi.decodeOptional(
        map['virtualNetworkSubnetId'],
        pulumi.decodeString,
      ),
      webdeployPublishBasicAuthenticationEnabled: pulumi.decodeOptional(
        map['webdeployPublishBasicAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_windows_web_app_auth_setting.dart';
import 'get_windows_web_app_auth_settings_v2.dart';
import 'get_windows_web_app_backup.dart';
import 'get_windows_web_app_connection_string.dart';
import 'get_windows_web_app_identity.dart';
import 'get_windows_web_app_log.dart';
import 'get_windows_web_app_site_config.dart';
import 'get_windows_web_app_site_credential.dart';
import 'get_windows_web_app_sticky_setting.dart';
import 'get_windows_web_app_storage_account.dart';

/// Result data returned by getWindowsWebApp.
class const GetWindowsWebAppResult({
  /// A map of key-value pairs of App Settings.
  final Map<String, String>? appSettings,

  /// A `authSettings` block as defined below.
  final List<GetWindowsWebAppAuthSetting>? authSettings,

  /// An `authSettingsV2` block as defined below.
  final List<GetWindowsWebAppAuthSettingsV2>? authSettingsV2s,

  /// A `backup` block as defined below.
  final List<GetWindowsWebAppBackup>? backups,

  /// Is Client Affinity enabled?
  final bool? clientAffinityEnabled,

  /// Are Client Certificates enabled?
  final bool? clientCertificateEnabled,

  /// Paths to exclude when using client certificates, separated by ;
  final String? clientCertificateExclusionPaths,

  /// The Client Certificate mode.
  final String? clientCertificateMode,

  /// A `connectionString` block as defined below.
  final List<GetWindowsWebAppConnectionString>? connectionStrings,

  /// The identifier used by App Service to perform domain ownership verification via DNS TXT record.
  final String? customDomainVerificationId,

  /// The Default Hostname of the Windows Web App.
  final String? defaultHostname,

  /// Is the Backup enabled?
  final bool? enabled,

  /// Are the default FTP Basic Authentication publishing credentials enabled.
  final bool? ftpPublishBasicAuthenticationEnabled,

  /// The ID of the App Service Environment used by App Service.
  final String? hostingEnvironmentId,

  /// Does the Windows Web App require HTTPS connections.
  final bool? httpsOnly,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A `identity` block as defined below.
  final List<GetWindowsWebAppIdentity>? identities,

  /// The string representation of the Windows Web App Kind.
  final String? kind,

  /// The Azure Region where the Windows Web App exists.
  final String? location,

  /// A `logs` block as defined below.
  final List<GetWindowsWebAppLog>? logs,

  /// The name of this Storage Account.
  final String? name,

  /// The list of Outbound IP Addresses for this Windows Web App.
  final List<String>? outboundIpAddressLists,

  /// A string representation of the list of Outbound IP Addresses for this Windows Web App.
  final String? outboundIpAddresses,

  /// The list of Possible Outbound IP Addresses that could be used by this Windows Web App.
  final List<String>? possibleOutboundIpAddressLists,

  /// The string representation of the list of Possible Outbound IP Addresses that could be used by this Windows Web App.
  final String? possibleOutboundIpAddresses,

  /// Is Public Network Access enabled for the Windows Web App.
  final bool? publicNetworkAccessEnabled,
  final String? resourceGroupName,

  /// The ID of the Service Plan in which this Windows Web App resides.
  final String? servicePlanId,

  /// A `siteConfig` block as defined below.
  final List<GetWindowsWebAppSiteConfig>? siteConfigs,

  /// A `siteCredential` block as defined below.
  final List<GetWindowsWebAppSiteCredential>? siteCredentials,

  /// A `stickySettings` block as defined below.
  final List<GetWindowsWebAppStickySetting>? stickySettings,

  /// A `storageAccount` block as defined below.
  final List<GetWindowsWebAppStorageAccount>? storageAccounts,

  /// A mapping of tags assigned to the Windows Web App.
  final Map<String, String>? tags,
  final bool? virtualNetworkBackupRestoreEnabled,

  /// The subnet id which the Windows Web App is vNet Integrated with.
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
            GetWindowsWebAppAuthSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'authSettingsV2s': ?switch (authSettingsV2s) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWindowsWebAppAuthSettingsV2,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'backups': ?switch (backups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetWindowsWebAppBackup, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'clientAffinityEnabled': ?clientAffinityEnabled,
      'clientCertificateEnabled': ?clientCertificateEnabled,
      'clientCertificateExclusionPaths': ?clientCertificateExclusionPaths,
      'clientCertificateMode': ?clientCertificateMode,
      'connectionStrings': ?switch (connectionStrings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWindowsWebAppConnectionString,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'customDomainVerificationId': ?customDomainVerificationId,
      'defaultHostname': ?defaultHostname,
      'enabled': ?enabled,
      'ftpPublishBasicAuthenticationEnabled':
          ?ftpPublishBasicAuthenticationEnabled,
      'hostingEnvironmentId': ?hostingEnvironmentId,
      'httpsOnly': ?httpsOnly,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWindowsWebAppIdentity,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'kind': ?kind,
      'location': ?location,
      'logs': ?switch (logs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetWindowsWebAppLog, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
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
            GetWindowsWebAppSiteConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'siteCredentials': ?switch (siteCredentials) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWindowsWebAppSiteCredential,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'stickySettings': ?switch (stickySettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWindowsWebAppStickySetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'storageAccounts': ?switch (storageAccounts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWindowsWebAppStorageAccount,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tags': ?tags,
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
        (value) =>
            pulumi.decodeObjectList(value, GetWindowsWebAppAuthSetting.fromMap),
      ),
      authSettingsV2s: pulumi.decodeOptional(
        map['authSettingsV2s'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsWebAppAuthSettingsV2.fromMap,
        ),
      ),
      backups: pulumi.decodeOptional(
        map['backups'],
        (value) =>
            pulumi.decodeObjectList(value, GetWindowsWebAppBackup.fromMap),
      ),
      clientAffinityEnabled: pulumi.decodeOptional(
        map['clientAffinityEnabled'],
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
          GetWindowsWebAppConnectionString.fromMap,
        ),
      ),
      customDomainVerificationId: pulumi.decodeOptional(
        map['customDomainVerificationId'],
        pulumi.decodeString,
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
      hostingEnvironmentId: pulumi.decodeOptional(
        map['hostingEnvironmentId'],
        pulumi.decodeString,
      ),
      httpsOnly: pulumi.decodeOptional(map['httpsOnly'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) =>
            pulumi.decodeObjectList(value, GetWindowsWebAppIdentity.fromMap),
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      logs: pulumi.decodeOptional(
        map['logs'],
        (value) => pulumi.decodeObjectList(value, GetWindowsWebAppLog.fromMap),
      ),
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
        (value) =>
            pulumi.decodeObjectList(value, GetWindowsWebAppSiteConfig.fromMap),
      ),
      siteCredentials: pulumi.decodeOptional(
        map['siteCredentials'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsWebAppSiteCredential.fromMap,
        ),
      ),
      stickySettings: pulumi.decodeOptional(
        map['stickySettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsWebAppStickySetting.fromMap,
        ),
      ),
      storageAccounts: pulumi.decodeOptional(
        map['storageAccounts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsWebAppStorageAccount.fromMap,
        ),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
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

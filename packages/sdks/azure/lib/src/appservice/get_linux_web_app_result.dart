// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_linux_web_app_auth_setting.dart';
import 'get_linux_web_app_auth_settings_v2.dart';
import 'get_linux_web_app_backup.dart';
import 'get_linux_web_app_connection_string.dart';
import 'get_linux_web_app_identity.dart';
import 'get_linux_web_app_log.dart';
import 'get_linux_web_app_site_config.dart';
import 'get_linux_web_app_site_credential.dart';
import 'get_linux_web_app_sticky_setting.dart';
import 'get_linux_web_app_storage_account.dart';

/// Result data returned by getLinuxWebApp.
class const GetLinuxWebAppResult({
  /// An `appMetadata` block as defined below.
  final Map<String, String>? appMetadata,

  /// An `appSettings` block as defined below.
  final Map<String, String>? appSettings,

  /// An `authSettings` block as defined below.
  final List<GetLinuxWebAppAuthSetting>? authSettings,

  /// An `authSettingsV2` block as defined below.
  final List<GetLinuxWebAppAuthSettingsV2>? authSettingsV2s,

  /// The current availability state. Possible values are `Normal`, `Limited`, and `DisasterRecoveryMode`.
  final String? availability,

  /// A `backup` block as defined below.
  final List<GetLinuxWebAppBackup>? backups,

  /// Is Client Affinity enabled?
  final bool? clientAffinityEnabled,

  /// Are Client Certificates enabled?
  final bool? clientCertificateEnabled,

  /// Paths to exclude when using client certificates, separated by ;
  final String? clientCertificateExclusionPaths,

  /// The Client Certificate mode.
  final String? clientCertificateMode,

  /// A `connectionString` block as defined below.
  final List<GetLinuxWebAppConnectionString>? connectionStrings,

  /// The identifier used by App Service to perform domain ownership verification via DNS TXT record.
  final String? customDomainVerificationId,

  /// The default hostname of the Linux Web App.
  final String? defaultHostname,

  /// Is the Backup enabled?
  final bool? enabled,

  /// Are the default FTP Basic Authentication publishing credentials enabled.
  final bool? ftpPublishBasicAuthenticationEnabled,

  /// The ID of the App Service Environment used by App Service.
  final String? hostingEnvironmentId,

  /// Should the Linux Web App require HTTPS connections.
  final bool? httpsOnly,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A `identity` block as defined below.
  final List<GetLinuxWebAppIdentity>? identities,
  final String? keyVaultReferenceIdentityId,

  /// The Kind value for this Linux Web App.
  final String? kind,

  /// The Azure Region where the Linux Web App exists.
  final String? location,

  /// A `logs` block as defined below.
  final List<GetLinuxWebAppLog>? logs,

  /// The name of this Storage Account.
  final String? name,

  /// A `outboundIpAddressList` block as defined below.
  final List<String>? outboundIpAddressLists,

  /// A comma separated list of outbound IP addresses - such as `52.23.25.3,52.143.43.12`.
  final String? outboundIpAddresses,

  /// A `possibleOutboundIpAddressList` block as defined below.
  final List<String>? possibleOutboundIpAddressLists,

  /// A comma separated list of outbound IP addresses - such as `52.23.25.3,52.143.43.12,52.143.43.17` - not all of which are necessarily in use. Superset of `outboundIpAddresses`.
  final String? possibleOutboundIpAddresses,

  /// Is Public Network Access enabled for this Linux Web App.
  final bool? publicNetworkAccessEnabled,
  final String? resourceGroupName,

  /// The ID of the Service Plan that this Linux Web App exists in.
  final String? servicePlanId,

  /// A `siteConfig` block as defined below.
  final List<GetLinuxWebAppSiteConfig>? siteConfigs,

  /// A `siteCredential` block as defined below.
  final List<GetLinuxWebAppSiteCredential>? siteCredentials,

  /// A `stickySettings` block as defined below.
  final List<GetLinuxWebAppStickySetting>? stickySettings,

  /// A `storageAccount` block as defined below.
  final List<GetLinuxWebAppStorageAccount>? storageAccounts,

  /// A mapping of tags assigned to the Linux Web App.
  final Map<String, String>? tags,

  /// The current usage state. Possible values are `Normal` and `Exceeded`.
  final String? usage,

  /// Whether backup and restore operations over the linked virtual network are enabled.
  final bool? virtualNetworkBackupRestoreEnabled,

  /// The subnet id which the Linux Web App is vNet Integrated with.
  final String? virtualNetworkSubnetId,

  /// Are the default WebDeploy Basic Authentication publishing credentials enabled.
  final bool? webdeployPublishBasicAuthenticationEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appMetadata': ?appMetadata,
      'appSettings': ?appSettings,
      'authSettings': ?switch (authSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLinuxWebAppAuthSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'authSettingsV2s': ?switch (authSettingsV2s) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLinuxWebAppAuthSettingsV2,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'availability': ?availability,
      'backups': ?switch (backups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetLinuxWebAppBackup, Map<String, dynamic>>(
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
            GetLinuxWebAppConnectionString,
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
          pulumi.Input.encodeList<GetLinuxWebAppIdentity, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'keyVaultReferenceIdentityId': ?keyVaultReferenceIdentityId,
      'kind': ?kind,
      'location': ?location,
      'logs': ?switch (logs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetLinuxWebAppLog, Map<String, dynamic>>(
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
            GetLinuxWebAppSiteConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'siteCredentials': ?switch (siteCredentials) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLinuxWebAppSiteCredential,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'stickySettings': ?switch (stickySettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLinuxWebAppStickySetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'storageAccounts': ?switch (storageAccounts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLinuxWebAppStorageAccount,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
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
      appMetadata: pulumi.decodeOptional(
        map['appMetadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      appSettings: pulumi.decodeOptional(
        map['appSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      authSettings: pulumi.decodeOptional(
        map['authSettings'],
        (value) =>
            pulumi.decodeObjectList(value, GetLinuxWebAppAuthSetting.fromMap),
      ),
      authSettingsV2s: pulumi.decodeOptional(
        map['authSettingsV2s'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxWebAppAuthSettingsV2.fromMap,
        ),
      ),
      availability: pulumi.decodeOptional(
        map['availability'],
        pulumi.decodeString,
      ),
      backups: pulumi.decodeOptional(
        map['backups'],
        (value) => pulumi.decodeObjectList(value, GetLinuxWebAppBackup.fromMap),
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
          GetLinuxWebAppConnectionString.fromMap,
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
            pulumi.decodeObjectList(value, GetLinuxWebAppIdentity.fromMap),
      ),
      keyVaultReferenceIdentityId: pulumi.decodeOptional(
        map['keyVaultReferenceIdentityId'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      logs: pulumi.decodeOptional(
        map['logs'],
        (value) => pulumi.decodeObjectList(value, GetLinuxWebAppLog.fromMap),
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
            pulumi.decodeObjectList(value, GetLinuxWebAppSiteConfig.fromMap),
      ),
      siteCredentials: pulumi.decodeOptional(
        map['siteCredentials'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxWebAppSiteCredential.fromMap,
        ),
      ),
      stickySettings: pulumi.decodeOptional(
        map['stickySettings'],
        (value) =>
            pulumi.decodeObjectList(value, GetLinuxWebAppStickySetting.fromMap),
      ),
      storageAccounts: pulumi.decodeOptional(
        map['storageAccounts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxWebAppStorageAccount.fromMap,
        ),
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

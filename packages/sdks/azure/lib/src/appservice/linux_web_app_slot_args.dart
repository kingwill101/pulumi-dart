// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linux_web_app_slot_auth_settings.dart';
import 'linux_web_app_slot_auth_settings_v2.dart';
import 'linux_web_app_slot_backup.dart';
import 'linux_web_app_slot_connection_string.dart';
import 'linux_web_app_slot_identity.dart';
import 'linux_web_app_slot_logs.dart';
import 'linux_web_app_slot_site_config.dart';
import 'linux_web_app_slot_storage_account.dart';

/// {@template pulumi_appservice_linux_web_app_slot_linux_web_app_slot_args_doc}
/// The set of arguments for LinuxWebAppSlot.
/// {@endtemplate}
/// {@macro pulumi_appservice_linux_web_app_slot_linux_web_app_slot_args_doc}
class const LinuxWebAppSlotArgs({
  /// The ID of the Linux Web App this Deployment Slot will be part of.
  required final pulumi.Input<String> appServiceId,

  /// A map of key-value pairs of App Settings.
  final pulumi.Input<Map<String, String>?>? appSettings,

  /// An `authSettings` block as defined below.
  final pulumi.Input<LinuxWebAppSlotAuthSettings?>? authSettings,

  /// An `authSettingsV2` block as defined below.
  final pulumi.Input<LinuxWebAppSlotAuthSettingsV2?>? authSettingsV2,

  /// A `backup` block as defined below.
  final pulumi.Input<LinuxWebAppSlotBackup?>? backup,

  /// Should Client Affinity be enabled?
  final pulumi.Input<bool?>? clientAffinityEnabled,

  /// Should Client Certificates be enabled?
  final pulumi.Input<bool?>? clientCertificateEnabled,

  /// Paths to exclude when using client certificates, separated by ;
  ///
  /// &gt; **Note:** TLS 1.3 and HTTP 2.0 don't support TLS renegotiation. These protocols will not work if your app is configured with client certificate settings that use TLS renegotiation. Either set `clientCertificateEnabled` to `false`, or set `clientCertificateMode` to `Optional` or `Required` and remove all `clientCertificateExclusionPaths`.
  final pulumi.Input<String?>? clientCertificateExclusionPaths,

  /// The Client Certificate mode. Possible values are `Required`, `Optional`, and `OptionalInteractiveUser`. This property has no effect when `clientCertEnabled` is `false`. Defaults to `Required`.
  final pulumi.Input<String?>? clientCertificateMode,

  /// One or more `connectionString` blocks as defined below.
  final pulumi.Input<List<LinuxWebAppSlotConnectionString>?>? connectionStrings,

  /// Should the Linux Web App be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Should the default FTP Basic Authentication publishing profile be enabled. Defaults to `true`.
  final pulumi.Input<bool?>? ftpPublishBasicAuthenticationEnabled,

  /// Should the Linux Web App require HTTPS connections. Defaults to `false`.
  final pulumi.Input<bool?>? httpsOnly,

  /// An `identity` block as defined below.
  final pulumi.Input<LinuxWebAppSlotIdentity?>? identity,

  /// The User Assigned Identity ID used for accessing KeyVault secrets. The identity must be assigned to the application in the `identity` block. [For more information see - Access vaults with a user-assigned identity](https://docs.microsoft.com/azure/app-service/app-service-key-vault-references#access-vaults-with-a-user-assigned-identity).
  final pulumi.Input<String?>? keyVaultReferenceIdentityId,

  /// A `logs` block as defined below.
  final pulumi.Input<LinuxWebAppSlotLogs?>? logs,

  /// The name which should be used for this Linux Web App Slot. Changing this forces a new Linux Web App Slot to be created.
  ///
  /// &gt; **Note:** Terraform will perform a name availability check as part of the creation progress, if this Web App is part of an App Service Environment terraform will require Read permission on the ASE for this to complete reliably.
  final pulumi.Input<String?>? name,

  /// Should public network access be enabled for the Web App. Defaults to `true`.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// The ID of the Service Plan in which to run this slot. If not specified the same Service Plan as the Linux Web App will be used.
  ///
  /// &gt; **Note:** `servicePlanId` should only be specified if it differs from the Service Plan of the associated Linux Web App.
  final pulumi.Input<String?>? servicePlanId,

  /// A `siteConfig` block as defined below.
  required final pulumi.Input<LinuxWebAppSlotSiteConfig> siteConfig,

  /// One or more `storageAccount` blocks as defined below.
  final pulumi.Input<List<LinuxWebAppSlotStorageAccount>?>? storageAccounts,

  /// A mapping of tags that should be assigned to the Linux Web App.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Whether backup and restore operations over the linked virtual network are enabled. Defaults to `false`.
  final pulumi.Input<bool?>? virtualNetworkBackupRestoreEnabled,

  /// The subnet id which will be used by this Web App Slot for [regional virtual network integration](https://docs.microsoft.com/en-us/azure/app-service/overview-vnet-integration#regional-virtual-network-integration).
  ///
  /// &gt; **Note:** The AzureRM Terraform provider provides regional virtual network integration via the standalone resource appServiceVirtualNetworkSwiftConnection and in-line within this resource using the `virtualNetworkSubnetId` property. You cannot use both methods simultaneously. If the virtual network is set via the resource `appServiceVirtualNetworkSwiftConnection` then `ignoreChanges` should be used in the web app slot configuration.
  ///
  /// &gt; **Note:** Assigning the `virtualNetworkSubnetId` property requires [RBAC permissions on the subnet](https://docs.microsoft.com/en-us/azure/app-service/overview-vnet-integration#permissions)
  final pulumi.Input<String?>? virtualNetworkSubnetId,

  /// Should the traffic for the image pull be routed over virtual network enabled. Defaults to `false`.
  ///
  /// &gt; **Note:** The feature can also be enabled via the app setting `WEBSITE_PULL_IMAGE_OVER_VNET`. Must be set to `true` when running in an App Service Environment.
  final pulumi.Input<bool?>? vnetImagePullEnabled,

  /// Should the default WebDeploy Basic Authentication publishing credentials enabled. Defaults to `true`.
  ///
  /// &gt; **Note:** Setting this value to true will disable the ability to use `zipDeployFile` which currently relies on the default publishing profile.
  final pulumi.Input<bool?>? webdeployPublishBasicAuthenticationEnabled,

  /// The local path and filename of the Zip packaged application to deploy to this Linux Web App.
  ///
  /// &gt; **Note:** Using this value requires `WEBSITE_RUN_FROM_PACKAGE=1` to be set on the App in `appSettings`. Refer to the [Azure docs](https://docs.microsoft.com/en-us/azure/app-service/deploy-run-package) for further details.
  final pulumi.Input<String?>? zipDeployFile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appServiceId': appServiceId,
      'appSettings': ?appSettings,
      'authSettings':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxWebAppSlotAuthSettings,
            Map<String, dynamic>
          >(authSettings, (value) => value.toMap()),
      'authSettingsV2':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxWebAppSlotAuthSettingsV2,
            Map<String, dynamic>
          >(authSettingsV2, (value) => value.toMap()),
      'backup':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxWebAppSlotBackup,
            Map<String, dynamic>
          >(backup, (value) => value.toMap()),
      'clientAffinityEnabled': ?clientAffinityEnabled,
      'clientCertificateEnabled': ?clientCertificateEnabled,
      'clientCertificateExclusionPaths': ?clientCertificateExclusionPaths,
      'clientCertificateMode': ?clientCertificateMode,
      'connectionStrings':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinuxWebAppSlotConnectionString>,
            List<Map<String, dynamic>>
          >(
            connectionStrings,
            (value) =>
                pulumi.Input.encodeList<
                  LinuxWebAppSlotConnectionString,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': ?enabled,
      'ftpPublishBasicAuthenticationEnabled':
          ?ftpPublishBasicAuthenticationEnabled,
      'httpsOnly': ?httpsOnly,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxWebAppSlotIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'keyVaultReferenceIdentityId': ?keyVaultReferenceIdentityId,
      'logs':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxWebAppSlotLogs,
            Map<String, dynamic>
          >(logs, (value) => value.toMap()),
      'name': ?name,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'servicePlanId': ?servicePlanId,
      'siteConfig':
          pulumi.Input.mapInputValue<
            LinuxWebAppSlotSiteConfig,
            Map<String, dynamic>
          >(siteConfig, (value) => value.toMap()),
      'storageAccounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinuxWebAppSlotStorageAccount>,
            List<Map<String, dynamic>>
          >(
            storageAccounts,
            (value) =>
                pulumi.Input.encodeList<
                  LinuxWebAppSlotStorageAccount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'virtualNetworkBackupRestoreEnabled': ?virtualNetworkBackupRestoreEnabled,
      'virtualNetworkSubnetId': ?virtualNetworkSubnetId,
      'vnetImagePullEnabled': ?vnetImagePullEnabled,
      'webdeployPublishBasicAuthenticationEnabled':
          ?webdeployPublishBasicAuthenticationEnabled,
      'zipDeployFile': ?zipDeployFile,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appServiceId: pulumi.decodeInput(
        map['appServiceId'],
        pulumi.decodeString,
      ),
      appSettings: pulumi.decodeOptionalInput(
        map['appSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      authSettings: pulumi.decodeOptionalObjectInput(
        map['authSettings'],
        LinuxWebAppSlotAuthSettings.fromMap,
      ),
      authSettingsV2: pulumi.decodeOptionalObjectInput(
        map['authSettingsV2'],
        LinuxWebAppSlotAuthSettingsV2.fromMap,
      ),
      backup: pulumi.decodeOptionalObjectInput(
        map['backup'],
        LinuxWebAppSlotBackup.fromMap,
      ),
      clientAffinityEnabled: pulumi.decodeOptionalInput(
        map['clientAffinityEnabled'],
        pulumi.decodeBool,
      ),
      clientCertificateEnabled: pulumi.decodeOptionalInput(
        map['clientCertificateEnabled'],
        pulumi.decodeBool,
      ),
      clientCertificateExclusionPaths: pulumi.decodeOptionalInput(
        map['clientCertificateExclusionPaths'],
        pulumi.decodeString,
      ),
      clientCertificateMode: pulumi.decodeOptionalInput(
        map['clientCertificateMode'],
        pulumi.decodeString,
      ),
      connectionStrings: pulumi.decodeOptionalInput(
        map['connectionStrings'],
        (value) => pulumi.decodeObjectList(
          value,
          LinuxWebAppSlotConnectionString.fromMap,
        ),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      ftpPublishBasicAuthenticationEnabled: pulumi.decodeOptionalInput(
        map['ftpPublishBasicAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
      httpsOnly: pulumi.decodeOptionalInput(
        map['httpsOnly'],
        pulumi.decodeBool,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        LinuxWebAppSlotIdentity.fromMap,
      ),
      keyVaultReferenceIdentityId: pulumi.decodeOptionalInput(
        map['keyVaultReferenceIdentityId'],
        pulumi.decodeString,
      ),
      logs: pulumi.decodeOptionalObjectInput(
        map['logs'],
        LinuxWebAppSlotLogs.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      servicePlanId: pulumi.decodeOptionalInput(
        map['servicePlanId'],
        pulumi.decodeString,
      ),
      siteConfig: pulumi.decodeObjectInput(
        map['siteConfig'],
        LinuxWebAppSlotSiteConfig.fromMap,
      ),
      storageAccounts: pulumi.decodeOptionalInput(
        map['storageAccounts'],
        (value) => pulumi.decodeObjectList(
          value,
          LinuxWebAppSlotStorageAccount.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualNetworkBackupRestoreEnabled: pulumi.decodeOptionalInput(
        map['virtualNetworkBackupRestoreEnabled'],
        pulumi.decodeBool,
      ),
      virtualNetworkSubnetId: pulumi.decodeOptionalInput(
        map['virtualNetworkSubnetId'],
        pulumi.decodeString,
      ),
      vnetImagePullEnabled: pulumi.decodeOptionalInput(
        map['vnetImagePullEnabled'],
        pulumi.decodeBool,
      ),
      webdeployPublishBasicAuthenticationEnabled: pulumi.decodeOptionalInput(
        map['webdeployPublishBasicAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
      zipDeployFile: pulumi.decodeOptionalInput(
        map['zipDeployFile'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linux_web_app_auth_settings.dart';
import 'linux_web_app_auth_settings_v2.dart';
import 'linux_web_app_backup.dart';
import 'linux_web_app_connection_string.dart';
import 'linux_web_app_identity.dart';
import 'linux_web_app_logs.dart';
import 'linux_web_app_site_config.dart';
import 'linux_web_app_sticky_settings.dart';
import 'linux_web_app_storage_account.dart';

/// {@template pulumi_appservice_linux_web_app_linux_web_app_args_doc}
/// The set of arguments for LinuxWebApp.
/// {@endtemplate}
/// {@macro pulumi_appservice_linux_web_app_linux_web_app_args_doc}
class const LinuxWebAppArgs({
  /// A map of key-value pairs of App Settings.
  final pulumi.Input<Map<String, String>?>? appSettings,

  /// A `authSettings` block as defined below.
  final pulumi.Input<LinuxWebAppAuthSettings?>? authSettings,

  /// An `authSettingsV2` block as defined below.
  final pulumi.Input<LinuxWebAppAuthSettingsV2?>? authSettingsV2,

  /// A `backup` block as defined below.
  final pulumi.Input<LinuxWebAppBackup?>? backup,

  /// Should Client Affinity be enabled?
  final pulumi.Input<bool?>? clientAffinityEnabled,

  /// Should Client Certificates be enabled?
  final pulumi.Input<bool?>? clientCertificateEnabled,

  /// Paths to exclude when using client certificates, separated by ;
  ///
  /// &gt; **Note:** TLS 1.3 and HTTP 2.0 don't support TLS renegotiation. These protocols will not work if your app is configured with client certificate settings that use TLS renegotiation. Either set `clientCertificateEnabled` to `false`, or set `clientCertificateMode` to `Optional` or `Required` and remove all `clientCertificateExclusionPaths`.
  final pulumi.Input<String?>? clientCertificateExclusionPaths,

  /// The Client Certificate mode. Possible values are `Required`, `Optional`, and `OptionalInteractiveUser`. This property has no effect when `clientCertificateEnabled` is `false`. Defaults to `Required`.
  final pulumi.Input<String?>? clientCertificateMode,

  /// One or more `connectionString` blocks as defined below.
  final pulumi.Input<List<LinuxWebAppConnectionString>?>? connectionStrings,

  /// Should the Linux Web App be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Should the default FTP Basic Authentication publishing profile be enabled. Defaults to `true`.
  final pulumi.Input<bool?>? ftpPublishBasicAuthenticationEnabled,

  /// Should the Linux Web App require HTTPS connections. Defaults to `false`.
  final pulumi.Input<bool?>? httpsOnly,

  /// An `identity` block as defined below.
  final pulumi.Input<LinuxWebAppIdentity?>? identity,

  /// The User Assigned Identity ID used for accessing KeyVault secrets. The identity must be assigned to the application in the `identity` block. [For more information see - Access vaults with a user-assigned identity](https://docs.microsoft.com/azure/app-service/app-service-key-vault-references#access-vaults-with-a-user-assigned-identity).
  final pulumi.Input<String?>? keyVaultReferenceIdentityId,

  /// The Azure Region where the Linux Web App should exist. Changing this forces a new Linux Web App to be created.
  final pulumi.Input<String?>? location,

  /// A `logs` block as defined below.
  final pulumi.Input<LinuxWebAppLogs?>? logs,

  /// The name which should be used for this Linux Web App. Changing this forces a new Linux Web App to be created.
  ///
  /// &gt; **Note:** Terraform will perform a name availability check as part of the creation progress, if this Web App is part of an App Service Environment terraform will require Read permission on the ASE for this to complete reliably.
  final pulumi.Input<String?>? name,

  /// Should public network access be enabled for the Web App. Defaults to `true`.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// The name of the Resource Group where the Linux Web App should exist. Changing this forces a new Linux Web App to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The ID of the Service Plan that this Linux App Service will be created in.
  required final pulumi.Input<String> servicePlanId,

  /// A `siteConfig` block as defined below.
  required final pulumi.Input<LinuxWebAppSiteConfig> siteConfig,

  /// A `stickySettings` block as defined below.
  final pulumi.Input<LinuxWebAppStickySettings?>? stickySettings,

  /// One or more `storageAccount` blocks as defined below.
  final pulumi.Input<List<LinuxWebAppStorageAccount>?>? storageAccounts,

  /// A mapping of tags which should be assigned to the Linux Web App.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Whether backup and restore operations over the linked virtual network are enabled. Defaults to `false`.
  final pulumi.Input<bool?>? virtualNetworkBackupRestoreEnabled,

  /// The subnet id which will be used by this Web App for [regional virtual network integration](https://docs.microsoft.com/en-us/azure/app-service/overview-vnet-integration#regional-virtual-network-integration).
  ///
  /// &gt; **Note:** The AzureRM Terraform provider provides regional virtual network integration via the standalone resource appServiceVirtualNetworkSwiftConnection and in-line within this resource using the `virtualNetworkSubnetId` property. You cannot use both methods simultaneously. If the virtual network is set via the resource `appServiceVirtualNetworkSwiftConnection` then `ignoreChanges` should be used in the web app configuration.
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
  /// &gt; **Note:** Using this value requires either `WEBSITE_RUN_FROM_PACKAGE=1` or `SCM_DO_BUILD_DURING_DEPLOYMENT=true` to be set on the App in `appSettings`. Refer to the Azure docs on [running the Web App directly from the Zip package](https://learn.microsoft.com/en-us/azure/app-service/deploy-run-package), or [automating the build for Zip deploy](https://learn.microsoft.com/en-us/azure/app-service/deploy-zip#enable-build-automation-for-zip-deploy) for further details.
  final pulumi.Input<String?>? zipDeployFile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appSettings': ?appSettings,
      'authSettings':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxWebAppAuthSettings,
            Map<String, dynamic>
          >(authSettings, (value) => value.toMap()),
      'authSettingsV2':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxWebAppAuthSettingsV2,
            Map<String, dynamic>
          >(authSettingsV2, (value) => value.toMap()),
      'backup':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxWebAppBackup,
            Map<String, dynamic>
          >(backup, (value) => value.toMap()),
      'clientAffinityEnabled': ?clientAffinityEnabled,
      'clientCertificateEnabled': ?clientCertificateEnabled,
      'clientCertificateExclusionPaths': ?clientCertificateExclusionPaths,
      'clientCertificateMode': ?clientCertificateMode,
      'connectionStrings':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinuxWebAppConnectionString>,
            List<Map<String, dynamic>>
          >(
            connectionStrings,
            (value) =>
                pulumi.Input.encodeList<
                  LinuxWebAppConnectionString,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': ?enabled,
      'ftpPublishBasicAuthenticationEnabled':
          ?ftpPublishBasicAuthenticationEnabled,
      'httpsOnly': ?httpsOnly,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxWebAppIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'keyVaultReferenceIdentityId': ?keyVaultReferenceIdentityId,
      'location': ?location,
      'logs':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxWebAppLogs,
            Map<String, dynamic>
          >(logs, (value) => value.toMap()),
      'name': ?name,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'resourceGroupName': resourceGroupName,
      'servicePlanId': servicePlanId,
      'siteConfig':
          pulumi.Input.mapInputValue<
            LinuxWebAppSiteConfig,
            Map<String, dynamic>
          >(siteConfig, (value) => value.toMap()),
      'stickySettings':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxWebAppStickySettings,
            Map<String, dynamic>
          >(stickySettings, (value) => value.toMap()),
      'storageAccounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinuxWebAppStorageAccount>,
            List<Map<String, dynamic>>
          >(
            storageAccounts,
            (value) =>
                pulumi.Input.encodeList<
                  LinuxWebAppStorageAccount,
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
      appSettings: pulumi.decodeOptionalInput(
        map['appSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      authSettings: pulumi.decodeOptionalObjectInput(
        map['authSettings'],
        LinuxWebAppAuthSettings.fromMap,
      ),
      authSettingsV2: pulumi.decodeOptionalObjectInput(
        map['authSettingsV2'],
        LinuxWebAppAuthSettingsV2.fromMap,
      ),
      backup: pulumi.decodeOptionalObjectInput(
        map['backup'],
        LinuxWebAppBackup.fromMap,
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
        (value) =>
            pulumi.decodeObjectList(value, LinuxWebAppConnectionString.fromMap),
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
        LinuxWebAppIdentity.fromMap,
      ),
      keyVaultReferenceIdentityId: pulumi.decodeOptionalInput(
        map['keyVaultReferenceIdentityId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      logs: pulumi.decodeOptionalObjectInput(
        map['logs'],
        LinuxWebAppLogs.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      servicePlanId: pulumi.decodeInput(
        map['servicePlanId'],
        pulumi.decodeString,
      ),
      siteConfig: pulumi.decodeObjectInput(
        map['siteConfig'],
        LinuxWebAppSiteConfig.fromMap,
      ),
      stickySettings: pulumi.decodeOptionalObjectInput(
        map['stickySettings'],
        LinuxWebAppStickySettings.fromMap,
      ),
      storageAccounts: pulumi.decodeOptionalInput(
        map['storageAccounts'],
        (value) =>
            pulumi.decodeObjectList(value, LinuxWebAppStorageAccount.fromMap),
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

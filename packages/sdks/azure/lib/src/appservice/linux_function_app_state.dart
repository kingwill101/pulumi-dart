// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linux_function_app_auth_settings.dart';
import 'linux_function_app_auth_settings_v2.dart';
import 'linux_function_app_backup.dart';
import 'linux_function_app_connection_string.dart';
import 'linux_function_app_identity.dart';
import 'linux_function_app_site_config.dart';
import 'linux_function_app_site_credential.dart';
import 'linux_function_app_sticky_settings.dart';
import 'linux_function_app_storage_account.dart';

/// Input properties used for looking up and filtering LinuxFunctionApp resources.
class const LinuxFunctionAppState({
  /// A map of key-value pairs for [App Settings](https://docs.microsoft.com/azure/azure-functions/functions-app-settings) and custom values.
  ///
  /// &gt; **Note:** For runtime related settings, please use `nodeVersion` in `siteConfig` to set the node version and use `functionsExtensionVersion` to set the function runtime version, terraform will assign the values to the key `WEBSITE_NODE_DEFAULT_VERSION` and `FUNCTIONS_EXTENSION_VERSION` in app setting.
  ///
  /// &gt; **Note:** For storage related settings, please use related properties that are available such as `storageAccountAccessKey`, terraform will assign the value to keys such as `WEBSITE_CONTENTAZUREFILECONNECTIONSTRING`, `AzureWebJobsStorage` in app_setting.
  ///
  /// &gt; **Note:** For application insight related settings, please use `applicationInsightsConnectionString` and `applicationInsightsKey`, terraform will assign the value to the key `APPINSIGHTS_INSTRUMENTATIONKEY` and `APPLICATIONINSIGHTS_CONNECTION_STRING` in app setting.
  ///
  /// &gt; **Note:** For health check related settings, please use `healthCheckEvictionTimeInMin`, terraform will assign the value to the key `WEBSITE_HEALTHCHECK_MAXPINGFAILURES` in app setting.
  ///
  /// &gt; **Note:** Please create a predefined share if you are restricting your storage account to a virtual network by setting `WEBSITE_CONTENTOVERVNET` to 1 in app_setting.
  final pulumi.Input<Map<String, String>?>? appSettings,

  /// A `authSettings` block as defined below.
  final pulumi.Input<LinuxFunctionAppAuthSettings?>? authSettings,

  /// An `authSettingsV2` block as defined below.
  final pulumi.Input<LinuxFunctionAppAuthSettingsV2?>? authSettingsV2,

  /// A `backup` block as defined below.
  final pulumi.Input<LinuxFunctionAppBackup?>? backup,

  /// Should built in logging be enabled. Configures `AzureWebJobsDashboard` app setting based on the configured storage setting. Defaults to `true`.
  ///
  /// &gt; **Note:** `builtinLoggingEnabled` is only supported for function app whose function runtime is running on version 1.x.
  final pulumi.Input<bool?>? builtinLoggingEnabled,

  /// Should the function app use Client Certificates.
  final pulumi.Input<bool?>? clientCertificateEnabled,

  /// Paths to exclude when using client certificates, separated by ;
  ///
  /// &gt; **Note:** TLS 1.3 and HTTP 2.0 don't support TLS renegotiation. These protocols will not work if your app is configured with client certificate settings that use TLS renegotiation. Either set `clientCertificateEnabled` to `false`, or set `clientCertificateMode` to `Optional` or `Required` and remove all `clientCertificateExclusionPaths`.
  final pulumi.Input<String?>? clientCertificateExclusionPaths,

  /// The mode of the Function App's client certificates requirement for incoming requests. Possible values are `Required`, `Optional`, and `OptionalInteractiveUser`. Defaults to `Optional`.
  final pulumi.Input<String?>? clientCertificateMode,

  /// One or more `connectionString` blocks as defined below.
  final pulumi.Input<List<LinuxFunctionAppConnectionString>?>?
  connectionStrings,

  /// Should the settings for linking the Function App to storage be suppressed.
  final pulumi.Input<bool?>? contentShareForceDisabled,

  /// The identifier used by App Service to perform domain ownership verification via DNS TXT record.
  final pulumi.Input<String?>? customDomainVerificationId,

  /// The amount of memory in gigabyte-seconds that your application is allowed to consume per day. Setting this value only affects function apps under the consumption plan. Defaults to `0`.
  final pulumi.Input<int?>? dailyMemoryTimeQuota,

  /// The default hostname of the Linux Function App.
  final pulumi.Input<String?>? defaultHostname,

  /// Is the Function App enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Should the default FTP Basic Authentication publishing profile be enabled. Defaults to `true`.
  final pulumi.Input<bool?>? ftpPublishBasicAuthenticationEnabled,

  /// The runtime version associated with the Function App. Defaults to `~4`.
  final pulumi.Input<String?>? functionsExtensionVersion,

  /// The ID of the App Service Environment used by Function App.
  final pulumi.Input<String?>? hostingEnvironmentId,

  /// Can the Function App only be accessed via HTTPS? Defaults to `false`.
  final pulumi.Input<bool?>? httpsOnly,

  /// A `identity` block as defined below.
  final pulumi.Input<LinuxFunctionAppIdentity?>? identity,

  /// The User Assigned Identity ID used for accessing KeyVault secrets. The identity must be assigned to the application in the `identity` block. [For more information see - Access vaults with a user-assigned identity](https://docs.microsoft.com/azure/app-service/app-service-key-vault-references#access-vaults-with-a-user-assigned-identity)
  final pulumi.Input<String?>? keyVaultReferenceIdentityId,

  /// The Kind value for this Linux Function App.
  final pulumi.Input<String?>? kind,

  /// The Azure Region where the Linux Function App should exist. Changing this forces a new Linux Function App to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Linux Function App. Changing this forces a new Linux Function App to be created. Limit the function name to 32 characters to avoid naming collisions. For more information about [Function App naming rule](https://docs.microsoft.com/en-us/azure/azure-resource-manager/management/resource-name-rules#microsoftweb) and [Host ID Collisions](https://github.com/Azure/azure-functions-host/wiki/Host-IDs#host-id-collisions)
  final pulumi.Input<String?>? name,

  /// A list of outbound IP addresses. For example `["52.23.25.3", "52.143.43.12"]`
  final pulumi.Input<List<String>?>? outboundIpAddressLists,

  /// A comma separated list of outbound IP addresses as a string. For example `52.23.25.3,52.143.43.12`.
  final pulumi.Input<String?>? outboundIpAddresses,

  /// A list of possible outbound IP addresses, not all of which are necessarily in use. This is a superset of `outboundIpAddressList`. For example `["52.23.25.3", "52.143.43.12"]`.
  final pulumi.Input<List<String>?>? possibleOutboundIpAddressLists,

  /// A comma separated list of possible outbound IP addresses as a string. For example `52.23.25.3,52.143.43.12,52.143.43.17`. This is a superset of `outboundIpAddresses`.
  final pulumi.Input<String?>? possibleOutboundIpAddresses,

  /// Should public network access be enabled for the Function App. Defaults to `true`.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// The name of the Resource Group where the Linux Function App should exist. Changing this forces a new Linux Function App to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The ID of the App Service Plan within which to create this Function App.
  final pulumi.Input<String?>? servicePlanId,

  /// A `siteConfig` block as defined below.
  final pulumi.Input<LinuxFunctionAppSiteConfig?>? siteConfig,

  /// A `siteCredential` block as defined below.
  final pulumi.Input<List<LinuxFunctionAppSiteCredential>?>? siteCredentials,

  /// A `stickySettings` block as defined below.
  final pulumi.Input<LinuxFunctionAppStickySettings?>? stickySettings,

  /// The access key which will be used to access the backend storage account for the Function App. Conflicts with `storageUsesManagedIdentity`.
  final pulumi.Input<String?>? storageAccountAccessKey,

  /// The backend storage account name which will be used by this Function App.
  final pulumi.Input<String?>? storageAccountName,

  /// One or more `storageAccount` blocks as defined below.
  final pulumi.Input<List<LinuxFunctionAppStorageAccount>?>? storageAccounts,

  /// The Key Vault Secret ID, optionally including version, that contains the Connection String to connect to the storage account for this Function App.
  ///
  /// &gt; **Note:** `storageKeyVaultSecretId` cannot be used with `storageAccountName`.
  ///
  /// &gt; **Note:** `storageKeyVaultSecretId` used without a version will use the latest version of the secret, however, the service can take up to 24h to pick up a rotation of the latest version. See the [official docs](https://docs.microsoft.com/azure/app-service/app-service-key-vault-references#rotation) for more information.
  final pulumi.Input<String?>? storageKeyVaultSecretId,

  /// Should the Function App use Managed Identity to access the storage account. Conflicts with `storageAccountAccessKey`.
  ///
  /// &gt; **Note:** One of `storageAccountAccessKey` or `storageUsesManagedIdentity` must be specified when using `storageAccountName`.
  final pulumi.Input<bool?>? storageUsesManagedIdentity,

  /// A mapping of tags which should be assigned to the Linux Function App.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Whether backup and restore operations over the linked virtual network are enabled. Defaults to `false`.
  final pulumi.Input<bool?>? virtualNetworkBackupRestoreEnabled,

  /// The subnet id which will be used by this Function App for [regional virtual network integration](https://docs.microsoft.com/en-us/azure/app-service/overview-vnet-integration#regional-virtual-network-integration).
  ///
  /// &gt; **Note:** The AzureRM Terraform provider provides regional virtual network integration via the standalone resource appServiceVirtualNetworkSwiftConnection and in-line within this resource using the `virtualNetworkSubnetId` property. You cannot use both methods simultaneously. If the virtual network is set via the resource `appServiceVirtualNetworkSwiftConnection` then `ignoreChanges` should be used in the function app configuration.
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

  /// The local path and filename of the Zip packaged application to deploy to this Linux Function App.
  ///
  /// &gt; **Note:** Using this value requires either `WEBSITE_RUN_FROM_PACKAGE=1` or `SCM_DO_BUILD_DURING_DEPLOYMENT=true` to be set on the App in `appSettings`. Refer to the [Azure docs](https://learn.microsoft.com/en-us/azure/azure-functions/functions-deployment-technologies) for further details.
  final pulumi.Input<String?>? zipDeployFile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appSettings': ?appSettings,
      'authSettings':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxFunctionAppAuthSettings,
            Map<String, dynamic>
          >(authSettings, (value) => value.toMap()),
      'authSettingsV2':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxFunctionAppAuthSettingsV2,
            Map<String, dynamic>
          >(authSettingsV2, (value) => value.toMap()),
      'backup':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxFunctionAppBackup,
            Map<String, dynamic>
          >(backup, (value) => value.toMap()),
      'builtinLoggingEnabled': ?builtinLoggingEnabled,
      'clientCertificateEnabled': ?clientCertificateEnabled,
      'clientCertificateExclusionPaths': ?clientCertificateExclusionPaths,
      'clientCertificateMode': ?clientCertificateMode,
      'connectionStrings':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinuxFunctionAppConnectionString>,
            List<Map<String, dynamic>>
          >(
            connectionStrings,
            (value) =>
                pulumi.Input.encodeList<
                  LinuxFunctionAppConnectionString,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxFunctionAppIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'keyVaultReferenceIdentityId': ?keyVaultReferenceIdentityId,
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
      'siteConfig':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxFunctionAppSiteConfig,
            Map<String, dynamic>
          >(siteConfig, (value) => value.toMap()),
      'siteCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinuxFunctionAppSiteCredential>,
            List<Map<String, dynamic>>
          >(
            siteCredentials,
            (value) =>
                pulumi.Input.encodeList<
                  LinuxFunctionAppSiteCredential,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stickySettings':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxFunctionAppStickySettings,
            Map<String, dynamic>
          >(stickySettings, (value) => value.toMap()),
      'storageAccountAccessKey': ?storageAccountAccessKey,
      'storageAccountName': ?storageAccountName,
      'storageAccounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinuxFunctionAppStorageAccount>,
            List<Map<String, dynamic>>
          >(
            storageAccounts,
            (value) =>
                pulumi.Input.encodeList<
                  LinuxFunctionAppStorageAccount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageKeyVaultSecretId': ?storageKeyVaultSecretId,
      'storageUsesManagedIdentity': ?storageUsesManagedIdentity,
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
        LinuxFunctionAppAuthSettings.fromMap,
      ),
      authSettingsV2: pulumi.decodeOptionalObjectInput(
        map['authSettingsV2'],
        LinuxFunctionAppAuthSettingsV2.fromMap,
      ),
      backup: pulumi.decodeOptionalObjectInput(
        map['backup'],
        LinuxFunctionAppBackup.fromMap,
      ),
      builtinLoggingEnabled: pulumi.decodeOptionalInput(
        map['builtinLoggingEnabled'],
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
          LinuxFunctionAppConnectionString.fromMap,
        ),
      ),
      contentShareForceDisabled: pulumi.decodeOptionalInput(
        map['contentShareForceDisabled'],
        pulumi.decodeBool,
      ),
      customDomainVerificationId: pulumi.decodeOptionalInput(
        map['customDomainVerificationId'],
        pulumi.decodeString,
      ),
      dailyMemoryTimeQuota: pulumi.decodeOptionalInput(
        map['dailyMemoryTimeQuota'],
        pulumi.decodeInt,
      ),
      defaultHostname: pulumi.decodeOptionalInput(
        map['defaultHostname'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      ftpPublishBasicAuthenticationEnabled: pulumi.decodeOptionalInput(
        map['ftpPublishBasicAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
      functionsExtensionVersion: pulumi.decodeOptionalInput(
        map['functionsExtensionVersion'],
        pulumi.decodeString,
      ),
      hostingEnvironmentId: pulumi.decodeOptionalInput(
        map['hostingEnvironmentId'],
        pulumi.decodeString,
      ),
      httpsOnly: pulumi.decodeOptionalInput(
        map['httpsOnly'],
        pulumi.decodeBool,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        LinuxFunctionAppIdentity.fromMap,
      ),
      keyVaultReferenceIdentityId: pulumi.decodeOptionalInput(
        map['keyVaultReferenceIdentityId'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outboundIpAddressLists: pulumi.decodeOptionalInput(
        map['outboundIpAddressLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      outboundIpAddresses: pulumi.decodeOptionalInput(
        map['outboundIpAddresses'],
        pulumi.decodeString,
      ),
      possibleOutboundIpAddressLists: pulumi.decodeOptionalInput(
        map['possibleOutboundIpAddressLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      possibleOutboundIpAddresses: pulumi.decodeOptionalInput(
        map['possibleOutboundIpAddresses'],
        pulumi.decodeString,
      ),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      servicePlanId: pulumi.decodeOptionalInput(
        map['servicePlanId'],
        pulumi.decodeString,
      ),
      siteConfig: pulumi.decodeOptionalObjectInput(
        map['siteConfig'],
        LinuxFunctionAppSiteConfig.fromMap,
      ),
      siteCredentials: pulumi.decodeOptionalInput(
        map['siteCredentials'],
        (value) => pulumi.decodeObjectList(
          value,
          LinuxFunctionAppSiteCredential.fromMap,
        ),
      ),
      stickySettings: pulumi.decodeOptionalObjectInput(
        map['stickySettings'],
        LinuxFunctionAppStickySettings.fromMap,
      ),
      storageAccountAccessKey: pulumi.decodeOptionalInput(
        map['storageAccountAccessKey'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeOptionalInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
      storageAccounts: pulumi.decodeOptionalInput(
        map['storageAccounts'],
        (value) => pulumi.decodeObjectList(
          value,
          LinuxFunctionAppStorageAccount.fromMap,
        ),
      ),
      storageKeyVaultSecretId: pulumi.decodeOptionalInput(
        map['storageKeyVaultSecretId'],
        pulumi.decodeString,
      ),
      storageUsesManagedIdentity: pulumi.decodeOptionalInput(
        map['storageUsesManagedIdentity'],
        pulumi.decodeBool,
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

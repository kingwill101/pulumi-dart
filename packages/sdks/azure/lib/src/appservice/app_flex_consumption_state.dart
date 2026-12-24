// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_flex_consumption_always_ready.dart';
import 'app_flex_consumption_auth_settings.dart';
import 'app_flex_consumption_auth_settings_v2.dart';
import 'app_flex_consumption_connection_string.dart';
import 'app_flex_consumption_identity.dart';
import 'app_flex_consumption_site_config.dart';
import 'app_flex_consumption_site_credential.dart';
import 'app_flex_consumption_sticky_settings.dart';

/// Input properties used for looking up and filtering AppFlexConsumption resources.
class const AppFlexConsumptionState({
  /// One or more `alwaysReady` blocks as defined below.
  final pulumi.Input<List<AppFlexConsumptionAlwaysReady>?>? alwaysReadies,

  /// A map of key-value pairs for [App Settings](https://docs.microsoft.com/azure/azure-functions/functions-app-settings) and custom values.
  ///
  /// &gt; **Note:** For storage related settings, please use related properties that are available such as `storageAccessKey`, terraform will assign the value to keys such as `WEBSITE_CONTENTAZUREFILECONNECTIONSTRING`, `AzureWebJobsStorage` in app_setting.
  ///
  /// &gt; **Note:** For application insight related settings, please use `applicationInsightsConnectionString` and `applicationInsightsKey`, terraform will assign the value to the key `APPINSIGHTS_INSTRUMENTATIONKEY` and `APPLICATIONINSIGHTS_CONNECTION_STRING` in app setting.
  ///
  /// &gt; **Note:** For health check related settings, please use `healthCheckEvictionTimeInMin`, terraform will assign the value to the key `WEBSITE_HEALTHCHECK_MAXPINGFAILURES` in app setting.
  ///
  /// &gt; **Note:** For those app settings that are deprecated or replaced by another properties for flex consumption function app, please check https://learn.microsoft.com/en-us/azure/azure-functions/functions-app-settings.
  final pulumi.Input<Map<String, String>?>? appSettings,

  /// A `authSettings` block as defined below.
  final pulumi.Input<AppFlexConsumptionAuthSettings?>? authSettings,

  /// An `authSettingsV2` block as defined below.
  final pulumi.Input<AppFlexConsumptionAuthSettingsV2?>? authSettingsV2,

  /// Should the function app use Client Certificates.
  final pulumi.Input<bool?>? clientCertificateEnabled,

  /// Paths to exclude when using client certificates, separated by ;
  final pulumi.Input<String?>? clientCertificateExclusionPaths,

  /// The mode of the Function App's client certificates requirement for incoming requests. Possible values are `Required`, `Optional`, and `OptionalInteractiveUser`. Defaults to `Optional`.
  final pulumi.Input<String?>? clientCertificateMode,

  /// One or more `connectionString` blocks as defined below.
  final pulumi.Input<List<AppFlexConsumptionConnectionString>?>?
  connectionStrings,

  /// The identifier used by App Service to perform domain ownership verification via DNS TXT record.
  final pulumi.Input<String?>? customDomainVerificationId,

  /// The default hostname of the Linux Function App.
  final pulumi.Input<String?>? defaultHostname,

  /// Is the Function App enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The ID of the App Service Environment used by Function App.
  final pulumi.Input<String?>? hostingEnvironmentId,

  /// The Http concurrency of the instances on which your app runs. The supported value are from `1` to `1000`.
  ///
  /// &gt; **Note:** A value will be assigned by the system if `httpConcurrency` is not specified.
  final pulumi.Input<int?>? httpConcurrency,

  /// Is Https Connection enforced to the function app. Defaults to `false`
  final pulumi.Input<bool?>? httpsOnly,

  /// A `identity` block as defined below.
  final pulumi.Input<AppFlexConsumptionIdentity?>? identity,

  /// The memory size of the instances on which your app runs. Reference the Microsoft Documentation for the [currently supported values](https://learn.microsoft.com/en-us/azure/azure-functions/flex-consumption-plan#instance-memory). Defaults to `2048`.
  final pulumi.Input<int?>? instanceMemoryInMb,

  /// The Kind value for this Linux Function App.
  final pulumi.Input<String?>? kind,

  /// The Azure Region where the Function App should exist. Changing this forces a new Function App to be created.
  final pulumi.Input<String?>? location,

  /// The number of workers this function app can scale out to. The supported value are from `1` to `1000`.
  final pulumi.Input<int?>? maximumInstanceCount,

  /// The name which should be used for this Function App. Changing this forces a new Function App to be created. Limit the function name to 32 characters to avoid naming collisions. For more information about [Function App naming rule](https://docs.microsoft.com/en-us/azure/azure-resource-manager/management/resource-name-rules#microsoftweb) and [Host ID Collisions](https://github.com/Azure/azure-functions-host/wiki/Host-IDs#host-id-collisions)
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

  /// The name of the Resource Group where the Function App should exist. Changing this forces a new Linux Function App to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The Runtime of the Linux Function App. Possible values are `node`, `dotnet-isolated`, `powershell`, `python`, `java` and `custom`.
  final pulumi.Input<String?>? runtimeName,

  /// The Runtime version of the Linux Function App. Accepted values varies with the value of `runtimeName`.
  ///
  /// &gt; **Note:** To get the most up-to-date list of supported versions, use command `az functionapp list-runtimes` or visit [Supported languages in Azure Functions](https://learn.microsoft.com/en-us/azure/azure-functions/supported-languages)
  final pulumi.Input<String?>? runtimeVersion,

  /// The ID of the App Service Plan within which to create this Function App. Changing this forces a new Linux Function App to be created.
  final pulumi.Input<String?>? servicePlanId,

  /// A `siteConfig` block as defined below.
  final pulumi.Input<AppFlexConsumptionSiteConfig?>? siteConfig,

  /// A `siteCredential` block as defined below.
  final pulumi.Input<List<AppFlexConsumptionSiteCredential>?>? siteCredentials,

  /// A `stickySettings` block as defined below.
  final pulumi.Input<AppFlexConsumptionStickySettings?>? stickySettings,

  /// The access key which will be used to access the backend storage account for the Function App.
  ///
  /// &gt; **Note:** The `storageAccessKey` must be specified when `storageAuthenticationType` is set to `StorageAccountConnectionString`.
  final pulumi.Input<String?>? storageAccessKey,

  /// The authentication type which will be used to access the backend storage account for the Function App. Possible values are `StorageAccountConnectionString`, `SystemAssignedIdentity`, and `UserAssignedIdentity`.
  final pulumi.Input<String?>? storageAuthenticationType,

  /// The backend storage container endpoint which will be used by this Function App.
  final pulumi.Input<String?>? storageContainerEndpoint,

  /// The storage container type used for the Function App. The current supported type is `blobContainer`.
  final pulumi.Input<String?>? storageContainerType,

  /// The user assigned Managed Identity to access the storage account. Conflicts with `storageAccessKey`.
  ///
  /// &gt; **Note:** The `storageUserAssignedIdentityId` must be specified when `storageAuthenticationType` is set to `UserAssignedIdentity`.
  final pulumi.Input<String?>? storageUserAssignedIdentityId,

  /// A mapping of tags which should be assigned to the Linux Function App.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The subnet id which will be used by this Function App for [regional virtual network integration](https://docs.microsoft.com/en-us/azure/app-service/overview-vnet-integration#regional-virtual-network-integration).
  ///
  /// &gt; **Note:** The AzureRM Terraform provider provides regional virtual network integration via the standalone resource azure.appservice.VirtualNetworkSwiftConnection and in-line within this resource using the `virtualNetworkSubnetId` property. You cannot use both methods simultaneously. If the virtual network is set via the resource `appServiceVirtualNetworkSwiftConnection` then `ignoreChanges` should be used in the function app configuration.
  ///
  /// &gt; **Note:** Assigning the `virtualNetworkSubnetId` property requires [RBAC permissions on the subnet](https://docs.microsoft.com/en-us/azure/app-service/overview-vnet-integration#permissions)
  final pulumi.Input<String?>? virtualNetworkSubnetId,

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
      'alwaysReadies':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppFlexConsumptionAlwaysReady>,
            List<Map<String, dynamic>>
          >(
            alwaysReadies,
            (value) =>
                pulumi.Input.encodeList<
                  AppFlexConsumptionAlwaysReady,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'appSettings': ?appSettings,
      'authSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AppFlexConsumptionAuthSettings,
            Map<String, dynamic>
          >(authSettings, (value) => value.toMap()),
      'authSettingsV2':
          ?pulumi.Input.mapOptionalInputValue<
            AppFlexConsumptionAuthSettingsV2,
            Map<String, dynamic>
          >(authSettingsV2, (value) => value.toMap()),
      'clientCertificateEnabled': ?clientCertificateEnabled,
      'clientCertificateExclusionPaths': ?clientCertificateExclusionPaths,
      'clientCertificateMode': ?clientCertificateMode,
      'connectionStrings':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppFlexConsumptionConnectionString>,
            List<Map<String, dynamic>>
          >(
            connectionStrings,
            (value) =>
                pulumi.Input.encodeList<
                  AppFlexConsumptionConnectionString,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customDomainVerificationId': ?customDomainVerificationId,
      'defaultHostname': ?defaultHostname,
      'enabled': ?enabled,
      'hostingEnvironmentId': ?hostingEnvironmentId,
      'httpConcurrency': ?httpConcurrency,
      'httpsOnly': ?httpsOnly,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            AppFlexConsumptionIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'instanceMemoryInMb': ?instanceMemoryInMb,
      'kind': ?kind,
      'location': ?location,
      'maximumInstanceCount': ?maximumInstanceCount,
      'name': ?name,
      'outboundIpAddressLists': ?outboundIpAddressLists,
      'outboundIpAddresses': ?outboundIpAddresses,
      'possibleOutboundIpAddressLists': ?possibleOutboundIpAddressLists,
      'possibleOutboundIpAddresses': ?possibleOutboundIpAddresses,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'resourceGroupName': ?resourceGroupName,
      'runtimeName': ?runtimeName,
      'runtimeVersion': ?runtimeVersion,
      'servicePlanId': ?servicePlanId,
      'siteConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AppFlexConsumptionSiteConfig,
            Map<String, dynamic>
          >(siteConfig, (value) => value.toMap()),
      'siteCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppFlexConsumptionSiteCredential>,
            List<Map<String, dynamic>>
          >(
            siteCredentials,
            (value) =>
                pulumi.Input.encodeList<
                  AppFlexConsumptionSiteCredential,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stickySettings':
          ?pulumi.Input.mapOptionalInputValue<
            AppFlexConsumptionStickySettings,
            Map<String, dynamic>
          >(stickySettings, (value) => value.toMap()),
      'storageAccessKey': ?storageAccessKey,
      'storageAuthenticationType': ?storageAuthenticationType,
      'storageContainerEndpoint': ?storageContainerEndpoint,
      'storageContainerType': ?storageContainerType,
      'storageUserAssignedIdentityId': ?storageUserAssignedIdentityId,
      'tags': ?tags,
      'virtualNetworkSubnetId': ?virtualNetworkSubnetId,
      'webdeployPublishBasicAuthenticationEnabled':
          ?webdeployPublishBasicAuthenticationEnabled,
      'zipDeployFile': ?zipDeployFile,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alwaysReadies: pulumi.decodeOptionalInput(
        map['alwaysReadies'],
        (value) => pulumi.decodeObjectList(
          value,
          AppFlexConsumptionAlwaysReady.fromMap,
        ),
      ),
      appSettings: pulumi.decodeOptionalInput(
        map['appSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      authSettings: pulumi.decodeOptionalObjectInput(
        map['authSettings'],
        AppFlexConsumptionAuthSettings.fromMap,
      ),
      authSettingsV2: pulumi.decodeOptionalObjectInput(
        map['authSettingsV2'],
        AppFlexConsumptionAuthSettingsV2.fromMap,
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
          AppFlexConsumptionConnectionString.fromMap,
        ),
      ),
      customDomainVerificationId: pulumi.decodeOptionalInput(
        map['customDomainVerificationId'],
        pulumi.decodeString,
      ),
      defaultHostname: pulumi.decodeOptionalInput(
        map['defaultHostname'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      hostingEnvironmentId: pulumi.decodeOptionalInput(
        map['hostingEnvironmentId'],
        pulumi.decodeString,
      ),
      httpConcurrency: pulumi.decodeOptionalInput(
        map['httpConcurrency'],
        pulumi.decodeInt,
      ),
      httpsOnly: pulumi.decodeOptionalInput(
        map['httpsOnly'],
        pulumi.decodeBool,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        AppFlexConsumptionIdentity.fromMap,
      ),
      instanceMemoryInMb: pulumi.decodeOptionalInput(
        map['instanceMemoryInMb'],
        pulumi.decodeInt,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maximumInstanceCount: pulumi.decodeOptionalInput(
        map['maximumInstanceCount'],
        pulumi.decodeInt,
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
      runtimeName: pulumi.decodeOptionalInput(
        map['runtimeName'],
        pulumi.decodeString,
      ),
      runtimeVersion: pulumi.decodeOptionalInput(
        map['runtimeVersion'],
        pulumi.decodeString,
      ),
      servicePlanId: pulumi.decodeOptionalInput(
        map['servicePlanId'],
        pulumi.decodeString,
      ),
      siteConfig: pulumi.decodeOptionalObjectInput(
        map['siteConfig'],
        AppFlexConsumptionSiteConfig.fromMap,
      ),
      siteCredentials: pulumi.decodeOptionalInput(
        map['siteCredentials'],
        (value) => pulumi.decodeObjectList(
          value,
          AppFlexConsumptionSiteCredential.fromMap,
        ),
      ),
      stickySettings: pulumi.decodeOptionalObjectInput(
        map['stickySettings'],
        AppFlexConsumptionStickySettings.fromMap,
      ),
      storageAccessKey: pulumi.decodeOptionalInput(
        map['storageAccessKey'],
        pulumi.decodeString,
      ),
      storageAuthenticationType: pulumi.decodeOptionalInput(
        map['storageAuthenticationType'],
        pulumi.decodeString,
      ),
      storageContainerEndpoint: pulumi.decodeOptionalInput(
        map['storageContainerEndpoint'],
        pulumi.decodeString,
      ),
      storageContainerType: pulumi.decodeOptionalInput(
        map['storageContainerType'],
        pulumi.decodeString,
      ),
      storageUserAssignedIdentityId: pulumi.decodeOptionalInput(
        map['storageUserAssignedIdentityId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualNetworkSubnetId: pulumi.decodeOptionalInput(
        map['virtualNetworkSubnetId'],
        pulumi.decodeString,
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

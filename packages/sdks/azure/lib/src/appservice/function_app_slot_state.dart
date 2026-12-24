// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_app_slot_auth_settings.dart';
import 'function_app_slot_connection_string.dart';
import 'function_app_slot_identity.dart';
import 'function_app_slot_site_config.dart';
import 'function_app_slot_site_credential.dart';

/// Input properties used for looking up and filtering FunctionAppSlot resources.
class const FunctionAppSlotState({
  /// The ID of the App Service Plan within which to create this Function App Slot. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? appServicePlanId,

  /// A key-value pair of App Settings.
  ///
  /// &gt; **Note:** When integrating a `CI/CD pipeline` and expecting to run from a deployed package in `Azure` you must seed your `app settings` as part of the application code for function app to be successfully deployed. `Important Default key pairs`: (`"WEBSITE_RUN_FROM_PACKAGE" = ""`, `"FUNCTIONS_WORKER_RUNTIME" = "node"` (or python, etc), `"WEBSITE_NODE_DEFAULT_VERSION" = "10.14.1"`, `"APPINSIGHTS_INSTRUMENTATIONKEY" = ""`).
  ///
  /// &gt; **NOTE:** The values for `AzureWebJobsStorage` and `FUNCTIONS_EXTENSION_VERSION` will be filled by other input arguments and shouldn't be configured separately. `AzureWebJobsStorage` is filled based on `storageAccountName` and `storageAccountAccessKey`. `FUNCTIONS_EXTENSION_VERSION` is filled based on `version`.
  ///
  /// &gt; **Note:**  When using an App Service Plan in the `Free` or `Shared` Tiers `use32BitWorkerProcess` must be set to `true`.
  final pulumi.Input<Map<String, String>?>? appSettings,

  /// An `authSettings` block as defined below.
  final pulumi.Input<FunctionAppSlotAuthSettings?>? authSettings,

  /// A `connectionString` block as defined below.
  final pulumi.Input<List<FunctionAppSlotConnectionString>?>? connectionStrings,

  /// The amount of memory in gigabyte-seconds that your application is allowed to consume per day. Setting this value only affects function apps under the consumption plan.
  final pulumi.Input<int?>? dailyMemoryTimeQuota,

  /// The default hostname associated with the Function App - such as `mysite.azurewebsites.net`
  final pulumi.Input<String?>? defaultHostname,

  /// Should the built-in logging of the Function App be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enableBuiltinLogging,

  /// Is the Function App enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The name of the Function App within which to create the Function App Slot. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? functionAppName,

  /// Can the Function App only be accessed via HTTPS? Defaults to `false`.
  final pulumi.Input<bool?>? httpsOnly,

  /// An `identity` block as defined below.
  final pulumi.Input<FunctionAppSlotIdentity?>? identity,

  /// The Function App kind - such as `functionapp,linux,container`
  final pulumi.Input<String?>? kind,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Function App. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A string indicating the Operating System type for this function app. The only possible value is `linux`. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** This value will be `linux` for Linux Derivatives or an empty string for Windows (default).
  final pulumi.Input<String?>? osType,

  /// A comma separated list of outbound IP addresses - such as `52.23.25.3,52.143.43.12`
  final pulumi.Input<String?>? outboundIpAddresses,

  /// A comma separated list of outbound IP addresses - such as `52.23.25.3,52.143.43.12,52.143.43.17` - not all of which are necessarily in use. Superset of `outboundIpAddresses`.
  final pulumi.Input<String?>? possibleOutboundIpAddresses,

  /// The name of the resource group in which to create the Function App Slot. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A `siteConfig` object as defined below.
  final pulumi.Input<FunctionAppSlotSiteConfig?>? siteConfig,

  /// A `siteCredential` block as defined below, which contains the site-level credentials used to publish to this Function App Slot.
  final pulumi.Input<List<FunctionAppSlotSiteCredential>?>? siteCredentials,

  /// The access key which will be used to access the backend storage account for the Function App.
  final pulumi.Input<String?>? storageAccountAccessKey,

  /// The backend storage account name which will be used by the Function App (such as the dashboard, logs). Changing this forces a new resource to be created.
  final pulumi.Input<String?>? storageAccountName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The runtime version associated with the Function App. Defaults to `~1`.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appServicePlanId': ?appServicePlanId,
      'appSettings': ?appSettings,
      'authSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionAppSlotAuthSettings,
            Map<String, dynamic>
          >(authSettings, (value) => value.toMap()),
      'connectionStrings':
          ?pulumi.Input.mapOptionalInputValue<
            List<FunctionAppSlotConnectionString>,
            List<Map<String, dynamic>>
          >(
            connectionStrings,
            (value) =>
                pulumi.Input.encodeList<
                  FunctionAppSlotConnectionString,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dailyMemoryTimeQuota': ?dailyMemoryTimeQuota,
      'defaultHostname': ?defaultHostname,
      'enableBuiltinLogging': ?enableBuiltinLogging,
      'enabled': ?enabled,
      'functionAppName': ?functionAppName,
      'httpsOnly': ?httpsOnly,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionAppSlotIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'osType': ?osType,
      'outboundIpAddresses': ?outboundIpAddresses,
      'possibleOutboundIpAddresses': ?possibleOutboundIpAddresses,
      'resourceGroupName': ?resourceGroupName,
      'siteConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionAppSlotSiteConfig,
            Map<String, dynamic>
          >(siteConfig, (value) => value.toMap()),
      'siteCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            List<FunctionAppSlotSiteCredential>,
            List<Map<String, dynamic>>
          >(
            siteCredentials,
            (value) =>
                pulumi.Input.encodeList<
                  FunctionAppSlotSiteCredential,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageAccountAccessKey': ?storageAccountAccessKey,
      'storageAccountName': ?storageAccountName,
      'tags': ?tags,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appServicePlanId: pulumi.decodeOptionalInput(
        map['appServicePlanId'],
        pulumi.decodeString,
      ),
      appSettings: pulumi.decodeOptionalInput(
        map['appSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      authSettings: pulumi.decodeOptionalObjectInput(
        map['authSettings'],
        FunctionAppSlotAuthSettings.fromMap,
      ),
      connectionStrings: pulumi.decodeOptionalInput(
        map['connectionStrings'],
        (value) => pulumi.decodeObjectList(
          value,
          FunctionAppSlotConnectionString.fromMap,
        ),
      ),
      dailyMemoryTimeQuota: pulumi.decodeOptionalInput(
        map['dailyMemoryTimeQuota'],
        pulumi.decodeInt,
      ),
      defaultHostname: pulumi.decodeOptionalInput(
        map['defaultHostname'],
        pulumi.decodeString,
      ),
      enableBuiltinLogging: pulumi.decodeOptionalInput(
        map['enableBuiltinLogging'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      functionAppName: pulumi.decodeOptionalInput(
        map['functionAppName'],
        pulumi.decodeString,
      ),
      httpsOnly: pulumi.decodeOptionalInput(
        map['httpsOnly'],
        pulumi.decodeBool,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        FunctionAppSlotIdentity.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
      outboundIpAddresses: pulumi.decodeOptionalInput(
        map['outboundIpAddresses'],
        pulumi.decodeString,
      ),
      possibleOutboundIpAddresses: pulumi.decodeOptionalInput(
        map['possibleOutboundIpAddresses'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      siteConfig: pulumi.decodeOptionalObjectInput(
        map['siteConfig'],
        FunctionAppSlotSiteConfig.fromMap,
      ),
      siteCredentials: pulumi.decodeOptionalInput(
        map['siteCredentials'],
        (value) => pulumi.decodeObjectList(
          value,
          FunctionAppSlotSiteCredential.fromMap,
        ),
      ),
      storageAccountAccessKey: pulumi.decodeOptionalInput(
        map['storageAccountAccessKey'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeOptionalInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_app_slot_auth_settings.dart';
import 'function_app_slot_connection_string.dart';
import 'function_app_slot_identity.dart';
import 'function_app_slot_site_config.dart';

/// {@template pulumi_appservice_function_app_slot_function_app_slot_args_doc}
/// The set of arguments for FunctionAppSlot.
/// {@endtemplate}
/// {@macro pulumi_appservice_function_app_slot_function_app_slot_args_doc}
class const FunctionAppSlotArgs({
  /// The ID of the App Service Plan within which to create this Function App Slot. Changing this forces a new resource to be created.
  required final pulumi.Input<String> appServicePlanId,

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

  /// Should the built-in logging of the Function App be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enableBuiltinLogging,

  /// Is the Function App enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The name of the Function App within which to create the Function App Slot. Changing this forces a new resource to be created.
  required final pulumi.Input<String> functionAppName,

  /// Can the Function App only be accessed via HTTPS? Defaults to `false`.
  final pulumi.Input<bool?>? httpsOnly,

  /// An `identity` block as defined below.
  final pulumi.Input<FunctionAppSlotIdentity?>? identity,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Function App. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A string indicating the Operating System type for this function app. The only possible value is `linux`. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** This value will be `linux` for Linux Derivatives or an empty string for Windows (default).
  final pulumi.Input<String?>? osType,

  /// The name of the resource group in which to create the Function App Slot. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A `siteConfig` object as defined below.
  final pulumi.Input<FunctionAppSlotSiteConfig?>? siteConfig,

  /// The access key which will be used to access the backend storage account for the Function App.
  required final pulumi.Input<String> storageAccountAccessKey,

  /// The backend storage account name which will be used by the Function App (such as the dashboard, logs). Changing this forces a new resource to be created.
  required final pulumi.Input<String> storageAccountName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The runtime version associated with the Function App. Defaults to `~1`.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appServicePlanId': appServicePlanId,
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
      'enableBuiltinLogging': ?enableBuiltinLogging,
      'enabled': ?enabled,
      'functionAppName': functionAppName,
      'httpsOnly': ?httpsOnly,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionAppSlotIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'osType': ?osType,
      'resourceGroupName': resourceGroupName,
      'siteConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionAppSlotSiteConfig,
            Map<String, dynamic>
          >(siteConfig, (value) => value.toMap()),
      'storageAccountAccessKey': storageAccountAccessKey,
      'storageAccountName': storageAccountName,
      'tags': ?tags,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appServicePlanId: pulumi.decodeInput(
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
      enableBuiltinLogging: pulumi.decodeOptionalInput(
        map['enableBuiltinLogging'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      functionAppName: pulumi.decodeInput(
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
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      siteConfig: pulumi.decodeOptionalObjectInput(
        map['siteConfig'],
        FunctionAppSlotSiteConfig.fromMap,
      ),
      storageAccountAccessKey: pulumi.decodeInput(
        map['storageAccountAccessKey'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeInput(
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

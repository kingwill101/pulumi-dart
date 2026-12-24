// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_bot_service_azure_bot_service_azure_bot_args_doc}
/// The set of arguments for ServiceAzureBot.
/// {@endtemplate}
/// {@macro pulumi_bot_service_azure_bot_service_azure_bot_args_doc}
class const ServiceAzureBotArgs({
  /// The CMK Key Vault Key URL that will be used to encrypt the Bot with the Customer Managed Encryption Key.
  ///
  /// &gt; **Note:** In order to utilize CMEK, you must add the `Key Vault Crypto Service Encryption User` role to the Azure-defined `Bot Service CMEK Prod` Service Principal. You must also enable `softDeleteEnabled` and `purgeProtectionEnabled` on the `azure.keyvault.KeyVault` that `cmkKeyVaultKeyUrl` refers to. [See Azure Documentation](https://learn.microsoft.com/en-us/azure/bot-service/bot-service-encryption?view=azure-bot-service-4.0#how-to-configure-your-azure-key-vault-instance)
  final pulumi.Input<String?>? cmkKeyVaultKeyUrl,

  /// The Application Insights API Key to associate with this Azure Bot Service.
  final pulumi.Input<String?>? developerAppInsightsApiKey,

  /// The resource ID of the Application Insights instance to associate with this Azure Bot Service.
  final pulumi.Input<String?>? developerAppInsightsApplicationId,

  /// The Application Insight Key to associate with this Azure Bot Service.
  final pulumi.Input<String?>? developerAppInsightsKey,

  /// The name that the Azure Bot Service will be displayed as. This defaults to the value set for `name` if not specified.
  final pulumi.Input<String?>? displayName,

  /// The Azure Bot Service endpoint.
  final pulumi.Input<String?>? endpoint,

  /// The Icon Url of the Azure Bot Service. Defaults to `https://docs.botframework.com/static/devportal/client/images/bot-framework-default.png`.
  final pulumi.Input<String?>? iconUrl,

  /// Is local authentication enabled? Defaults to `true`.
  final pulumi.Input<bool?>? localAuthenticationEnabled,

  /// The supported Azure location where the Azure Bot Service should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// A list of LUIS App IDs to associate with this Azure Bot Service.
  final pulumi.Input<List<String>?>? luisAppIds,

  /// The LUIS key to associate with this Azure Bot Service.
  final pulumi.Input<String?>? luisKey,

  /// The Microsoft Application ID for the Azure Bot Service. Changing this forces a new resource to be created.
  required final pulumi.Input<String> microsoftAppId,

  /// The ID of the Microsoft App Managed Identity for this Azure Bot Service. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? microsoftAppMsiId,

  /// The Tenant ID of the Microsoft App for this Azure Bot Service. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? microsoftAppTenantId,

  /// The Microsoft App Type for this Azure Bot Service. Possible values are `MultiTenant`, `SingleTenant` and `UserAssignedMSI`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Creation of `azure.bot.ServiceAzureBot` resources using the `MultiTenant` type is no longer supported by Azure, existing resources can continue using this type.
  final pulumi.Input<String?>? microsoftAppType,

  /// The name which should be used for this Azure Bot Service. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Whether public network access is enabled. Defaults to `true`.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// The name of the Resource Group where the Azure Bot Service should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The SKU of the Azure Bot Service. Accepted values are `F0` or `S1`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> sku,

  /// Is the streaming endpoint enabled for this Azure Bot Service. Defaults to `false`.
  final pulumi.Input<bool?>? streamingEndpointEnabled,

  /// A mapping of tags which should be assigned to this Azure Bot Service.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cmkKeyVaultKeyUrl': ?cmkKeyVaultKeyUrl,
      'developerAppInsightsApiKey': ?developerAppInsightsApiKey,
      'developerAppInsightsApplicationId': ?developerAppInsightsApplicationId,
      'developerAppInsightsKey': ?developerAppInsightsKey,
      'displayName': ?displayName,
      'endpoint': ?endpoint,
      'iconUrl': ?iconUrl,
      'localAuthenticationEnabled': ?localAuthenticationEnabled,
      'location': ?location,
      'luisAppIds': ?luisAppIds,
      'luisKey': ?luisKey,
      'microsoftAppId': microsoftAppId,
      'microsoftAppMsiId': ?microsoftAppMsiId,
      'microsoftAppTenantId': ?microsoftAppTenantId,
      'microsoftAppType': ?microsoftAppType,
      'name': ?name,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'resourceGroupName': resourceGroupName,
      'sku': sku,
      'streamingEndpointEnabled': ?streamingEndpointEnabled,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cmkKeyVaultKeyUrl: pulumi.decodeOptionalInput(
        map['cmkKeyVaultKeyUrl'],
        pulumi.decodeString,
      ),
      developerAppInsightsApiKey: pulumi.decodeOptionalInput(
        map['developerAppInsightsApiKey'],
        pulumi.decodeString,
      ),
      developerAppInsightsApplicationId: pulumi.decodeOptionalInput(
        map['developerAppInsightsApplicationId'],
        pulumi.decodeString,
      ),
      developerAppInsightsKey: pulumi.decodeOptionalInput(
        map['developerAppInsightsKey'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      iconUrl: pulumi.decodeOptionalInput(map['iconUrl'], pulumi.decodeString),
      localAuthenticationEnabled: pulumi.decodeOptionalInput(
        map['localAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      luisAppIds: pulumi.decodeOptionalInput(
        map['luisAppIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      luisKey: pulumi.decodeOptionalInput(map['luisKey'], pulumi.decodeString),
      microsoftAppId: pulumi.decodeInput(
        map['microsoftAppId'],
        pulumi.decodeString,
      ),
      microsoftAppMsiId: pulumi.decodeOptionalInput(
        map['microsoftAppMsiId'],
        pulumi.decodeString,
      ),
      microsoftAppTenantId: pulumi.decodeOptionalInput(
        map['microsoftAppTenantId'],
        pulumi.decodeString,
      ),
      microsoftAppType: pulumi.decodeOptionalInput(
        map['microsoftAppType'],
        pulumi.decodeString,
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
      sku: pulumi.decodeInput(map['sku'], pulumi.decodeString),
      streamingEndpointEnabled: pulumi.decodeOptionalInput(
        map['streamingEndpointEnabled'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

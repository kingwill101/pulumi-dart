// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_bot_channels_registration_channels_registration_args_doc}
/// The set of arguments for ChannelsRegistration.
/// {@endtemplate}
/// {@macro pulumi_bot_channels_registration_channels_registration_args_doc}
class const ChannelsRegistrationArgs({
  /// The CMK Key Vault Key URL to encrypt the Bot Channels Registration with the Customer Managed Encryption Key.
  ///
  /// &gt; **Note:** It has to add the Key Vault Access Policy for the `Bot Service CMEK Prod` Service Principal and the `softDeleteEnabled` and the `purgeProtectionEnabled` is enabled on the `azure.keyvault.KeyVault` resource while using `cmkKeyVaultUrl`.
  ///
  /// &gt; **Note:** It has to turn off the CMK feature before revoking Key Vault Access Policy. For more information, please refer to [Revoke access to customer-managed keys](https://docs.microsoft.com/azure/bot-service/bot-service-encryption?view=azure-bot-service-4.0&WT.mc_id=Portal-Microsoft_Azure_BotService#revoke-access-to-customer-managed-keys).
  final pulumi.Input<String?>? cmkKeyVaultUrl,

  /// The description of the Bot Channels Registration.
  final pulumi.Input<String?>? description,

  /// The Application Insights API Key to associate with the Bot Channels Registration.
  final pulumi.Input<String?>? developerAppInsightsApiKey,

  /// The Application Insights Application ID to associate with the Bot Channels Registration.
  final pulumi.Input<String?>? developerAppInsightsApplicationId,

  /// The Application Insights Key to associate with the Bot Channels Registration.
  final pulumi.Input<String?>? developerAppInsightsKey,

  /// The name of the Bot Channels Registration will be displayed as. This defaults to `name` if not specified.
  final pulumi.Input<String?>? displayName,

  /// The Bot Channels Registration endpoint.
  final pulumi.Input<String?>? endpoint,

  /// The icon URL to visually identify the Bot Channels Registration. Defaults to `https://docs.botframework.com/static/devportal/client/images/bot-framework-default.png`.
  final pulumi.Input<String?>? iconUrl,

  /// The supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The Microsoft Application ID for the Bot Channels Registration. Changing this forces a new resource to be created.
  required final pulumi.Input<String> microsoftAppId,

  /// The Microsoft Application Tenant ID for the Bot Channels Registration. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? microsoftAppTenantId,

  /// The Microsoft Application Type for the Bot Channels Registration. Possible values are `MultiTenant`, `SingleTenant` and `UserAssignedMSI`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Creation of `azure.bot.ChannelsRegistration` resources using the `MultiTenant` type is no longer supported by Azure, existing resources can continue using this type.
  final pulumi.Input<String?>? microsoftAppType,

  /// The ID of Microsoft Application User Assigned Identity for the Bot Channels Registration. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? microsoftAppUserAssignedIdentityId,

  /// Specifies the name of the Bot Channels Registration. Changing this forces a new resource to be created. Must be globally unique.
  final pulumi.Input<String?>? name,

  /// Is the Bot Channels Registration in an isolated network?
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// The name of the resource group in which to create the Bot Channels Registration. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The SKU of the Bot Channels Registration. Valid values include `F0` or `S1`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> sku,

  /// Is the streaming endpoint enabled for the Bot Channels Registration. Defaults to `false`.
  final pulumi.Input<bool?>? streamingEndpointEnabled,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cmkKeyVaultUrl': ?cmkKeyVaultUrl,
      'description': ?description,
      'developerAppInsightsApiKey': ?developerAppInsightsApiKey,
      'developerAppInsightsApplicationId': ?developerAppInsightsApplicationId,
      'developerAppInsightsKey': ?developerAppInsightsKey,
      'displayName': ?displayName,
      'endpoint': ?endpoint,
      'iconUrl': ?iconUrl,
      'location': ?location,
      'microsoftAppId': microsoftAppId,
      'microsoftAppTenantId': ?microsoftAppTenantId,
      'microsoftAppType': ?microsoftAppType,
      'microsoftAppUserAssignedIdentityId': ?microsoftAppUserAssignedIdentityId,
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
      cmkKeyVaultUrl: pulumi.decodeOptionalInput(
        map['cmkKeyVaultUrl'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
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
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      microsoftAppId: pulumi.decodeInput(
        map['microsoftAppId'],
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
      microsoftAppUserAssignedIdentityId: pulumi.decodeOptionalInput(
        map['microsoftAppUserAssignedIdentityId'],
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

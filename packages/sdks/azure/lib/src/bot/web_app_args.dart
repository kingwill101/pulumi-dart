// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_bot_web_app_web_app_args_doc}
/// The set of arguments for WebApp.
/// {@endtemplate}
/// {@macro pulumi_bot_web_app_web_app_args_doc}
class const WebAppArgs({
  /// The Application Insights API Key to associate with the Web App Bot.
  final pulumi.Input<String?>? developerAppInsightsApiKey,

  /// The Application Insights Application ID to associate with the Web App Bot.
  final pulumi.Input<String?>? developerAppInsightsApplicationId,

  /// The Application Insights Key to associate with the Web App Bot.
  final pulumi.Input<String?>? developerAppInsightsKey,

  /// The name of the Web App Bot will be displayed as. This defaults to `name` if not specified.
  final pulumi.Input<String?>? displayName,

  /// The Web App Bot endpoint.
  final pulumi.Input<String?>? endpoint,

  /// The supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// A list of LUIS App IDs to associate with the Web App Bot.
  final pulumi.Input<List<String>?>? luisAppIds,

  /// The LUIS key to associate with the Web App Bot.
  final pulumi.Input<String?>? luisKey,

  /// The Microsoft Application ID for the Web App Bot. Changing this forces a new resource to be created.
  required final pulumi.Input<String> microsoftAppId,

  /// The Microsoft Application Tenant ID for the Bot Channels Registration. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? microsoftAppTenantId,

  /// The Microsoft Application Type for the Bot Channels Registration. Possible values are `MultiTenant`, `SingleTenant` and `UserAssignedMSI`. Defaults to `MultiTenant`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Creation of `azure.bot.WebApp` resources using the `MultiTenant` type is no longer supported by Azure, existing resources can continue using this type.
  final pulumi.Input<String?>? microsoftAppType,

  /// The ID of Microsoft Application User Assigned Identity for the Bot Channels Registration. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? microsoftAppUserAssignedIdentityId,

  /// Specifies the name of the Web App Bot. Changing this forces a new resource to be created. Must be globally unique.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which to create the Web App Bot. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The SKU of the Web App Bot. Valid values include `F0` or `S1`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> sku,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'developerAppInsightsApiKey': ?developerAppInsightsApiKey,
      'developerAppInsightsApplicationId': ?developerAppInsightsApplicationId,
      'developerAppInsightsKey': ?developerAppInsightsKey,
      'displayName': ?displayName,
      'endpoint': ?endpoint,
      'location': ?location,
      'luisAppIds': ?luisAppIds,
      'luisKey': ?luisKey,
      'microsoftAppId': microsoftAppId,
      'microsoftAppTenantId': ?microsoftAppTenantId,
      'microsoftAppType': ?microsoftAppType,
      'microsoftAppUserAssignedIdentityId': ?microsoftAppUserAssignedIdentityId,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'sku': sku,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeInput(map['sku'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_security_perimeter_configuration_response.dart';
import 'private_endpoint_connection_response.dart';

/// The parameters to provide for the Bot.
class BotPropertiesResponse {
  /// Contains resource all settings defined as key/value pairs.
  final pulumi.Input<Map<String, String>?>? allSettings;

  /// The hint (e.g. keyVault secret resourceId) on how to fetch the app secret
  final pulumi.Input<String?>? appPasswordHint;

  /// The CMK encryption status
  final pulumi.Input<String> cmekEncryptionStatus;

  /// The CMK Url
  final pulumi.Input<String?>? cmekKeyVaultUrl;

  /// Collection of channels for which the bot is configured
  final pulumi.Input<List<String>> configuredChannels;

  /// The description of the bot
  final pulumi.Input<String?>? description;

  /// The Application Insights key
  final pulumi.Input<String?>? developerAppInsightKey;

  /// The Application Insights Api Key
  final pulumi.Input<String?>? developerAppInsightsApiKey;

  /// The Application Insights App Id
  final pulumi.Input<String?>? developerAppInsightsApplicationId;

  /// Opt-out of local authentication and ensure only MSI and AAD can be used exclusively for authentication.
  final pulumi.Input<bool?>? disableLocalAuth;

  /// The Name of the bot
  final pulumi.Input<String> displayName;

  /// Collection of channels for which the bot is enabled
  final pulumi.Input<List<String>> enabledChannels;

  /// The bot's endpoint
  final pulumi.Input<String> endpoint;

  /// The bot's endpoint version
  final pulumi.Input<String> endpointVersion;

  /// The Icon Url of the bot
  final pulumi.Input<String?>? iconUrl;

  /// Whether Cmek is enabled
  final pulumi.Input<bool?>? isCmekEnabled;

  /// Whether the bot is developerAppInsightsApiKey set
  final pulumi.Input<bool> isDeveloperAppInsightsApiKeySet;

  /// Whether the bot is streaming supported
  final pulumi.Input<bool?>? isStreamingSupported;

  /// Collection of LUIS App Ids
  final pulumi.Input<List<String>?>? luisAppIds;

  /// The LUIS Key
  final pulumi.Input<String?>? luisKey;

  /// The bot's manifest url
  final pulumi.Input<String?>? manifestUrl;

  /// Token used to migrate non Azure bot to azure subscription
  final pulumi.Input<String> migrationToken;

  /// Microsoft App Id for the bot
  final pulumi.Input<String> msaAppId;

  /// Microsoft App Managed Identity Resource Id for the bot
  final pulumi.Input<String?>? msaAppMSIResourceId;

  /// Microsoft App Tenant Id for the bot
  final pulumi.Input<String?>? msaAppTenantId;

  /// Microsoft App Type for the bot
  final pulumi.Input<String?>? msaAppType;

  /// List of Network Security Perimeter configurations for the bot
  final pulumi.Input<List<NetworkSecurityPerimeterConfigurationResponse>>
  networkSecurityPerimeterConfigurations;

  /// The hint to browser (e.g. protocol handler) on how to open the bot for authoring
  final pulumi.Input<String?>? openWithHint;

  /// Contains resource parameters defined as key/value pairs.
  final pulumi.Input<Map<String, String>?>? parameters;

  /// List of Private Endpoint Connections configured for the bot
  final pulumi.Input<List<PrivateEndpointConnectionResponse>>
  privateEndpointConnections;

  /// Provisioning state of the resource
  final pulumi.Input<String> provisioningState;

  /// Whether the bot is in an isolated network
  final pulumi.Input<String?>? publicNetworkAccess;

  /// Publishing credentials of the resource
  final pulumi.Input<String?>? publishingCredentials;

  /// The channel schema transformation version for the bot
  final pulumi.Input<String?>? schemaTransformationVersion;

  /// The storage resourceId for the bot
  final pulumi.Input<String?>? storageResourceId;

  /// The Tenant Id for the bot
  final pulumi.Input<String?>? tenantId;

  /// Creates a new [BotPropertiesResponse].
  /// [allSettings] Contains resource all settings defined as key/value pairs.
  /// [appPasswordHint] The hint (e.g. keyVault secret resourceId) on how to fetch the app secret
  /// [cmekEncryptionStatus] The CMK encryption status
  /// [cmekKeyVaultUrl] The CMK Url
  /// [configuredChannels] Collection of channels for which the bot is configured
  /// [description] The description of the bot
  /// [developerAppInsightKey] The Application Insights key
  /// [developerAppInsightsApiKey] The Application Insights Api Key
  /// [developerAppInsightsApplicationId] The Application Insights App Id
  /// [disableLocalAuth] Opt-out of local authentication and ensure only MSI and AAD can be used exclusively for authentication.
  /// [displayName] The Name of the bot
  /// [enabledChannels] Collection of channels for which the bot is enabled
  /// [endpoint] The bot's endpoint
  /// [endpointVersion] The bot's endpoint version
  /// [iconUrl] The Icon Url of the bot
  /// [isCmekEnabled] Whether Cmek is enabled
  /// [isDeveloperAppInsightsApiKeySet] Whether the bot is developerAppInsightsApiKey set
  /// [isStreamingSupported] Whether the bot is streaming supported
  /// [luisAppIds] Collection of LUIS App Ids
  /// [luisKey] The LUIS Key
  /// [manifestUrl] The bot's manifest url
  /// [migrationToken] Token used to migrate non Azure bot to azure subscription
  /// [msaAppId] Microsoft App Id for the bot
  /// [msaAppMSIResourceId] Microsoft App Managed Identity Resource Id for the bot
  /// [msaAppTenantId] Microsoft App Tenant Id for the bot
  /// [msaAppType] Microsoft App Type for the bot
  /// [networkSecurityPerimeterConfigurations] List of Network Security Perimeter configurations for the bot
  /// [openWithHint] The hint to browser (e.g. protocol handler) on how to open the bot for authoring
  /// [parameters] Contains resource parameters defined as key/value pairs.
  /// [privateEndpointConnections] List of Private Endpoint Connections configured for the bot
  /// [provisioningState] Provisioning state of the resource
  /// [publicNetworkAccess] Whether the bot is in an isolated network
  /// [publishingCredentials] Publishing credentials of the resource
  /// [schemaTransformationVersion] The channel schema transformation version for the bot
  /// [storageResourceId] The storage resourceId for the bot
  /// [tenantId] The Tenant Id for the bot
  new({
    this.allSettings,
    this.appPasswordHint,
    required this.cmekEncryptionStatus,
    this.cmekKeyVaultUrl,
    required this.configuredChannels,
    this.description,
    this.developerAppInsightKey,
    this.developerAppInsightsApiKey,
    this.developerAppInsightsApplicationId,
    this.disableLocalAuth,
    required this.displayName,
    required this.enabledChannels,
    required this.endpoint,
    required this.endpointVersion,
    pulumi.Input<String?>? iconUrl,
    pulumi.Input<bool?>? isCmekEnabled,
    required this.isDeveloperAppInsightsApiKeySet,
    pulumi.Input<bool?>? isStreamingSupported,
    this.luisAppIds,
    this.luisKey,
    this.manifestUrl,
    required this.migrationToken,
    required this.msaAppId,
    this.msaAppMSIResourceId,
    this.msaAppTenantId,
    this.msaAppType,
    required this.networkSecurityPerimeterConfigurations,
    this.openWithHint,
    this.parameters,
    required this.privateEndpointConnections,
    required this.provisioningState,
    pulumi.Input<String?>? publicNetworkAccess,
    this.publishingCredentials,
    this.schemaTransformationVersion,
    this.storageResourceId,
    this.tenantId,
  }) : iconUrl = iconUrl ?? pulumi.Input.fromValue(''),
       isCmekEnabled = isCmekEnabled ?? pulumi.Input.fromValue(false),
       isStreamingSupported =
           isStreamingSupported ?? pulumi.Input.fromValue(false),
       publicNetworkAccess =
           publicNetworkAccess ?? pulumi.Input.fromValue('Enabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allSettings': ?allSettings,
      'appPasswordHint': ?appPasswordHint,
      'cmekEncryptionStatus': cmekEncryptionStatus,
      'cmekKeyVaultUrl': ?cmekKeyVaultUrl,
      'configuredChannels': configuredChannels,
      'description': ?description,
      'developerAppInsightKey': ?developerAppInsightKey,
      'developerAppInsightsApiKey': ?developerAppInsightsApiKey,
      'developerAppInsightsApplicationId': ?developerAppInsightsApplicationId,
      'disableLocalAuth': ?disableLocalAuth,
      'displayName': displayName,
      'enabledChannels': enabledChannels,
      'endpoint': endpoint,
      'endpointVersion': endpointVersion,
      'iconUrl': ?iconUrl,
      'isCmekEnabled': ?isCmekEnabled,
      'isDeveloperAppInsightsApiKeySet': isDeveloperAppInsightsApiKeySet,
      'isStreamingSupported': ?isStreamingSupported,
      'luisAppIds': ?luisAppIds,
      'luisKey': ?luisKey,
      'manifestUrl': ?manifestUrl,
      'migrationToken': migrationToken,
      'msaAppId': msaAppId,
      'msaAppMSIResourceId': ?msaAppMSIResourceId,
      'msaAppTenantId': ?msaAppTenantId,
      'msaAppType': ?msaAppType,
      'networkSecurityPerimeterConfigurations':
          pulumi.Input.mapInputValue<
            List<NetworkSecurityPerimeterConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            networkSecurityPerimeterConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkSecurityPerimeterConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'openWithHint': ?openWithHint,
      'parameters': ?parameters,
      'privateEndpointConnections':
          pulumi.Input.mapInputValue<
            List<PrivateEndpointConnectionResponse>,
            List<Map<String, dynamic>>
          >(
            privateEndpointConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateEndpointConnectionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'publishingCredentials': ?publishingCredentials,
      'schemaTransformationVersion': ?schemaTransformationVersion,
      'storageResourceId': ?storageResourceId,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allSettings: pulumi.decodeOptionalInput(
        map['allSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      appPasswordHint: pulumi.decodeOptionalInput(
        map['appPasswordHint'],
        pulumi.decodeString,
      ),
      cmekEncryptionStatus: pulumi.decodeInput(
        map['cmekEncryptionStatus'],
        pulumi.decodeString,
      ),
      cmekKeyVaultUrl: pulumi.decodeOptionalInput(
        map['cmekKeyVaultUrl'],
        pulumi.decodeString,
      ),
      configuredChannels: pulumi.decodeInput(
        map['configuredChannels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      developerAppInsightKey: pulumi.decodeOptionalInput(
        map['developerAppInsightKey'],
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
      disableLocalAuth: pulumi.decodeOptionalInput(
        map['disableLocalAuth'],
        pulumi.decodeBool,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      enabledChannels: pulumi.decodeInput(
        map['enabledChannels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      endpointVersion: pulumi.decodeInput(
        map['endpointVersion'],
        pulumi.decodeString,
      ),
      iconUrl: pulumi.decodeOptionalInput(map['iconUrl'], pulumi.decodeString),
      isCmekEnabled: pulumi.decodeOptionalInput(
        map['isCmekEnabled'],
        pulumi.decodeBool,
      ),
      isDeveloperAppInsightsApiKeySet: pulumi.decodeInput(
        map['isDeveloperAppInsightsApiKeySet'],
        pulumi.decodeBool,
      ),
      isStreamingSupported: pulumi.decodeOptionalInput(
        map['isStreamingSupported'],
        pulumi.decodeBool,
      ),
      luisAppIds: pulumi.decodeOptionalInput(
        map['luisAppIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      luisKey: pulumi.decodeOptionalInput(map['luisKey'], pulumi.decodeString),
      manifestUrl: pulumi.decodeOptionalInput(
        map['manifestUrl'],
        pulumi.decodeString,
      ),
      migrationToken: pulumi.decodeInput(
        map['migrationToken'],
        pulumi.decodeString,
      ),
      msaAppId: pulumi.decodeInput(map['msaAppId'], pulumi.decodeString),
      msaAppMSIResourceId: pulumi.decodeOptionalInput(
        map['msaAppMSIResourceId'],
        pulumi.decodeString,
      ),
      msaAppTenantId: pulumi.decodeOptionalInput(
        map['msaAppTenantId'],
        pulumi.decodeString,
      ),
      msaAppType: pulumi.decodeOptionalInput(
        map['msaAppType'],
        pulumi.decodeString,
      ),
      networkSecurityPerimeterConfigurations: pulumi.decodeInput(
        map['networkSecurityPerimeterConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkSecurityPerimeterConfigurationResponse.fromMap,
        ),
      ),
      openWithHint: pulumi.decodeOptionalInput(
        map['openWithHint'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      privateEndpointConnections: pulumi.decodeInput(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      publishingCredentials: pulumi.decodeOptionalInput(
        map['publishingCredentials'],
        pulumi.decodeString,
      ),
      schemaTransformationVersion: pulumi.decodeOptionalInput(
        map['schemaTransformationVersion'],
        pulumi.decodeString,
      ),
      storageResourceId: pulumi.decodeOptionalInput(
        map['storageResourceId'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}

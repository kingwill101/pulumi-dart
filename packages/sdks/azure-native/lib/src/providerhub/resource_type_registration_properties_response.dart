// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allowed_resource_name_response.dart';
import 'allowed_unauthorized_actions_extension_response.dart';
import 'api_profile_response.dart';
import 'async_timeout_rule_response.dart';
import 'authorization_action_mapping_response.dart';
import 'extended_location_options_response.dart';
import 'linked_access_check_response.dart';
import 'linked_notification_rule_response.dart';
import 'linked_operation_rule_response.dart';
import 'logging_rule_response.dart';
import 'notification_response.dart';
import 'open_api_configuration_response.dart';
import 'quota_rule_response.dart';
import 'resource_concurrency_control_option_response.dart';
import 'resource_provider_authorization_rules_response.dart';
import 'resource_type_endpoint_response.dart';
import 'resource_type_on_behalf_of_token_response.dart';
import 'resource_type_registration_properties_availability_zone_rule_response.dart';
import 'resource_type_registration_properties_capacity_rule_response.dart';
import 'resource_type_registration_properties_check_name_availability_specifications_response.dart';
import 'resource_type_registration_properties_dsts_configuration_response.dart';
import 'resource_type_registration_properties_extension_options_response.dart';
import 'resource_type_registration_properties_features_rule_response.dart';
import 'resource_type_registration_properties_identity_management_response.dart';
import 'resource_type_registration_properties_legacy_policy_response.dart';
import 'resource_type_registration_properties_management_response.dart';
import 'resource_type_registration_properties_marketplace_options_response.dart';
import 'resource_type_registration_properties_request_header_options_response.dart';
import 'resource_type_registration_properties_resource_cache_response.dart';
import 'resource_type_registration_properties_resource_graph_configuration_response.dart';
import 'resource_type_registration_properties_resource_management_options_response.dart';
import 'resource_type_registration_properties_resource_move_policy_response.dart';
import 'resource_type_registration_properties_resource_query_management_response.dart';
import 'resource_type_registration_properties_resource_type_common_attribute_management_response.dart';
import 'resource_type_registration_properties_routing_rule_response.dart';
import 'resource_type_registration_properties_subscription_lifecycle_notification_specifications_response.dart';
import 'resource_type_registration_properties_template_deployment_options_response.dart';
import 'resource_type_registration_properties_template_deployment_policy_response.dart';
import 'service_tree_info_response.dart';
import 'subscription_state_rule_response.dart';
import 'swagger_specification_response.dart';
import 'throttling_rule_response.dart';
import 'token_auth_configuration_response.dart';

class const ResourceTypeRegistrationPropertiesResponse({
  /// Add resource list target locations?
  final pulumi.Input<bool?>? addResourceListTargetLocations,

  /// The additional options.
  final pulumi.Input<String?>? additionalOptions,

  /// The allow empty role assignments.
  final pulumi.Input<bool?>? allowEmptyRoleAssignments,

  /// The allowed resource names.
  final pulumi.Input<List<AllowedResourceNameResponse>?>? allowedResourceNames,

  /// Allowed template deployment reference actions.
  final pulumi.Input<List<String>?>? allowedTemplateDeploymentReferenceActions,

  /// The allowed unauthorized actions.
  final pulumi.Input<List<String>?>? allowedUnauthorizedActions,

  /// The allowed unauthorized actions extensions.
  final pulumi.Input<List<AllowedUnauthorizedActionsExtensionResponse>?>?
  allowedUnauthorizedActionsExtensions,

  /// The api profiles.
  final pulumi.Input<List<ApiProfileResponse>?>? apiProfiles,

  /// The async operation resource type name.
  final pulumi.Input<String?>? asyncOperationResourceTypeName,

  /// Async timeout rules
  final pulumi.Input<List<AsyncTimeoutRuleResponse>?>? asyncTimeoutRules,

  /// The authorization action mappings
  final pulumi.Input<List<AuthorizationActionMappingResponse>?>?
  authorizationActionMappings,

  /// The availability zone rule.
  final pulumi.Input<
    ResourceTypeRegistrationPropertiesAvailabilityZoneRuleResponse?
  >?
  availabilityZoneRule,

  /// Capacity rule.
  final pulumi.Input<ResourceTypeRegistrationPropertiesCapacityRuleResponse?>?
  capacityRule,

  /// The category.
  final pulumi.Input<String?>? category,

  /// The check name availability specifications.
  final pulumi.Input<
    ResourceTypeRegistrationPropertiesCheckNameAvailabilitySpecificationsResponse?
  >?
  checkNameAvailabilitySpecifications,

  /// Common API versions for the resource type.
  final pulumi.Input<List<String>?>? commonApiVersions,

  /// The cross tenant token validation.
  final pulumi.Input<String?>? crossTenantTokenValidation,

  /// The default api version.
  final pulumi.Input<String?>? defaultApiVersion,

  /// The disallowed action verbs.
  final pulumi.Input<List<String>?>? disallowedActionVerbs,

  /// The disallowed end user operations.
  final pulumi.Input<List<String>?>? disallowedEndUserOperations,

  /// The dsts configuration.
  final pulumi.Input<
    ResourceTypeRegistrationPropertiesDstsConfigurationResponse?
  >?
  dstsConfiguration,

  /// Whether async operation is enabled.
  final pulumi.Input<bool?>? enableAsyncOperation,

  /// Whether third party S2S is enabled.
  final pulumi.Input<bool?>? enableThirdPartyS2S,

  /// The extensions.
  final pulumi.Input<List<ResourceTypeEndpointResponse>?>? endpoints,

  /// The extended locations.
  final pulumi.Input<List<ExtendedLocationOptionsResponse>?>? extendedLocations,

  /// The extension options.
  final pulumi.Input<
    ResourceTypeRegistrationPropertiesExtensionOptionsResponse?
  >?
  extensionOptions,

  /// The features rule.
  final pulumi.Input<ResourceTypeRegistrationPropertiesFeaturesRuleResponse?>?
  featuresRule,

  /// The frontdoor request mode.
  final pulumi.Input<String?>? frontdoorRequestMode,

  /// Grouping tag.
  final pulumi.Input<String?>? groupingTag,

  /// The identity management.
  final pulumi.Input<
    ResourceTypeRegistrationPropertiesIdentityManagementResponse?
  >?
  identityManagement,

  /// Whether it is pure proxy.
  final pulumi.Input<bool?>? isPureProxy,

  /// The legacy name.
  final pulumi.Input<String?>? legacyName,

  /// The legacy names.
  final pulumi.Input<List<String>?>? legacyNames,

  /// The legacy policy.
  final pulumi.Input<ResourceTypeRegistrationPropertiesLegacyPolicyResponse?>?
  legacyPolicy,

  /// The linked access checks.
  final pulumi.Input<List<LinkedAccessCheckResponse>?>? linkedAccessChecks,

  /// The linked notification rules.
  final pulumi.Input<List<LinkedNotificationRuleResponse>?>?
  linkedNotificationRules,

  /// The linked operation rules.
  final pulumi.Input<List<LinkedOperationRuleResponse>?>? linkedOperationRules,

  /// The logging rules.
  final pulumi.Input<List<LoggingRuleResponse>?>? loggingRules,

  /// The resource provider management.
  final pulumi.Input<ResourceTypeRegistrationPropertiesManagementResponse?>?
  management,

  /// Manifest link.
  final pulumi.Input<String?>? manifestLink,

  /// Marketplace options.
  final pulumi.Input<
    ResourceTypeRegistrationPropertiesMarketplaceOptionsResponse?
  >?
  marketplaceOptions,

  /// The marketplace type.
  final pulumi.Input<String?>? marketplaceType,

  /// The metadata.
  final pulumi.Input<dynamic>? metadata,

  /// The notifications.
  final pulumi.Input<List<NotificationResponse>?>? notifications,

  /// The on behalf of tokens.
  final pulumi.Input<ResourceTypeOnBehalfOfTokenResponse?>? onBehalfOfTokens,

  /// The open api configuration.
  final pulumi.Input<OpenApiConfigurationResponse?>? openApiConfiguration,

  /// The policy execution type.
  final pulumi.Input<String?>? policyExecutionType,

  /// The provisioning state.
  required final pulumi.Input<String> provisioningState,

  /// The quota rule.
  final pulumi.Input<QuotaRuleResponse?>? quotaRule,

  /// The regionality.
  final pulumi.Input<String?>? regionality,

  /// The request header options.
  final pulumi.Input<
    ResourceTypeRegistrationPropertiesRequestHeaderOptionsResponse?
  >?
  requestHeaderOptions,

  /// The required features.
  final pulumi.Input<List<String>?>? requiredFeatures,

  /// Resource cache options.
  final pulumi.Input<ResourceTypeRegistrationPropertiesResourceCacheResponse?>?
  resourceCache,

  /// The resource concurrency control options.
  final pulumi.Input<Map<String, ResourceConcurrencyControlOptionResponse>?>?
  resourceConcurrencyControlOptions,

  /// The resource deletion policy.
  final pulumi.Input<String?>? resourceDeletionPolicy,

  /// The resource graph configuration.
  final pulumi.Input<
    ResourceTypeRegistrationPropertiesResourceGraphConfigurationResponse?
  >?
  resourceGraphConfiguration,

  /// Resource management options.
  final pulumi.Input<
    ResourceTypeRegistrationPropertiesResourceManagementOptionsResponse?
  >?
  resourceManagementOptions,

  /// The resource move policy.
  final pulumi.Input<
    ResourceTypeRegistrationPropertiesResourceMovePolicyResponse?
  >?
  resourceMovePolicy,

  /// The resource provider authorization rules.
  final pulumi.Input<ResourceProviderAuthorizationRulesResponse?>?
  resourceProviderAuthorizationRules,

  /// Resource query management options.
  final pulumi.Input<
    ResourceTypeRegistrationPropertiesResourceQueryManagementResponse?
  >?
  resourceQueryManagement,

  /// The resource sub type.
  final pulumi.Input<String?>? resourceSubType,

  /// Resource type common attribute management.
  final pulumi.Input<
    ResourceTypeRegistrationPropertiesResourceTypeCommonAttributeManagementResponse?
  >?
  resourceTypeCommonAttributeManagement,

  /// The resource validation.
  final pulumi.Input<String?>? resourceValidation,

  /// Routing rule.
  final pulumi.Input<ResourceTypeRegistrationPropertiesRoutingRuleResponse?>?
  routingRule,

  /// The resource routing type.
  final pulumi.Input<String?>? routingType,

  /// The service tree infos.
  final pulumi.Input<List<ServiceTreeInfoResponse>?>? serviceTreeInfos,

  /// The sku link.
  final pulumi.Input<String?>? skuLink,

  /// The subscription lifecycle notification specifications.
  final pulumi.Input<
    ResourceTypeRegistrationPropertiesSubscriptionLifecycleNotificationSpecificationsResponse?
  >?
  subscriptionLifecycleNotificationSpecifications,

  /// The subscription state rules.
  final pulumi.Input<List<SubscriptionStateRuleResponse>?>?
  subscriptionStateRules,

  /// Whether tags are supported.
  final pulumi.Input<bool?>? supportsTags,

  /// The swagger specifications.
  final pulumi.Input<List<SwaggerSpecificationResponse>?>?
  swaggerSpecifications,

  /// The template deployment options.
  final pulumi.Input<
    ResourceTypeRegistrationPropertiesTemplateDeploymentOptionsResponse?
  >?
  templateDeploymentOptions,

  /// The template deployment policy.
  final pulumi.Input<
    ResourceTypeRegistrationPropertiesTemplateDeploymentPolicyResponse?
  >?
  templateDeploymentPolicy,

  /// The throttling rules.
  final pulumi.Input<List<ThrottlingRuleResponse>?>? throttlingRules,

  /// The token auth configuration.
  final pulumi.Input<TokenAuthConfigurationResponse?>? tokenAuthConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addResourceListTargetLocations': ?addResourceListTargetLocations,
      'additionalOptions': ?additionalOptions,
      'allowEmptyRoleAssignments': ?allowEmptyRoleAssignments,
      'allowedResourceNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<AllowedResourceNameResponse>,
            List<Map<String, dynamic>>
          >(
            allowedResourceNames,
            (value) =>
                pulumi.Input.encodeList<
                  AllowedResourceNameResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'allowedTemplateDeploymentReferenceActions':
          ?allowedTemplateDeploymentReferenceActions,
      'allowedUnauthorizedActions': ?allowedUnauthorizedActions,
      'allowedUnauthorizedActionsExtensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AllowedUnauthorizedActionsExtensionResponse>,
            List<Map<String, dynamic>>
          >(
            allowedUnauthorizedActionsExtensions,
            (value) =>
                pulumi.Input.encodeList<
                  AllowedUnauthorizedActionsExtensionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiProfiles':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiProfileResponse>,
            List<Map<String, dynamic>>
          >(
            apiProfiles,
            (value) =>
                pulumi.Input.encodeList<
                  ApiProfileResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'asyncOperationResourceTypeName': ?asyncOperationResourceTypeName,
      'asyncTimeoutRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<AsyncTimeoutRuleResponse>,
            List<Map<String, dynamic>>
          >(
            asyncTimeoutRules,
            (value) =>
                pulumi.Input.encodeList<
                  AsyncTimeoutRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'authorizationActionMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthorizationActionMappingResponse>,
            List<Map<String, dynamic>>
          >(
            authorizationActionMappings,
            (value) =>
                pulumi.Input.encodeList<
                  AuthorizationActionMappingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'availabilityZoneRule':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesAvailabilityZoneRuleResponse,
            Map<String, dynamic>
          >(availabilityZoneRule, (value) => value.toMap()),
      'capacityRule':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesCapacityRuleResponse,
            Map<String, dynamic>
          >(capacityRule, (value) => value.toMap()),
      'category': ?category,
      'checkNameAvailabilitySpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesCheckNameAvailabilitySpecificationsResponse,
            Map<String, dynamic>
          >(checkNameAvailabilitySpecifications, (value) => value.toMap()),
      'commonApiVersions': ?commonApiVersions,
      'crossTenantTokenValidation': ?crossTenantTokenValidation,
      'defaultApiVersion': ?defaultApiVersion,
      'disallowedActionVerbs': ?disallowedActionVerbs,
      'disallowedEndUserOperations': ?disallowedEndUserOperations,
      'dstsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesDstsConfigurationResponse,
            Map<String, dynamic>
          >(dstsConfiguration, (value) => value.toMap()),
      'enableAsyncOperation': ?enableAsyncOperation,
      'enableThirdPartyS2S': ?enableThirdPartyS2S,
      'endpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceTypeEndpointResponse>,
            List<Map<String, dynamic>>
          >(
            endpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceTypeEndpointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'extendedLocations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExtendedLocationOptionsResponse>,
            List<Map<String, dynamic>>
          >(
            extendedLocations,
            (value) =>
                pulumi.Input.encodeList<
                  ExtendedLocationOptionsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'extensionOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesExtensionOptionsResponse,
            Map<String, dynamic>
          >(extensionOptions, (value) => value.toMap()),
      'featuresRule':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesFeaturesRuleResponse,
            Map<String, dynamic>
          >(featuresRule, (value) => value.toMap()),
      'frontdoorRequestMode': ?frontdoorRequestMode,
      'groupingTag': ?groupingTag,
      'identityManagement':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesIdentityManagementResponse,
            Map<String, dynamic>
          >(identityManagement, (value) => value.toMap()),
      'isPureProxy': ?isPureProxy,
      'legacyName': ?legacyName,
      'legacyNames': ?legacyNames,
      'legacyPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesLegacyPolicyResponse,
            Map<String, dynamic>
          >(legacyPolicy, (value) => value.toMap()),
      'linkedAccessChecks':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinkedAccessCheckResponse>,
            List<Map<String, dynamic>>
          >(
            linkedAccessChecks,
            (value) =>
                pulumi.Input.encodeList<
                  LinkedAccessCheckResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'linkedNotificationRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinkedNotificationRuleResponse>,
            List<Map<String, dynamic>>
          >(
            linkedNotificationRules,
            (value) =>
                pulumi.Input.encodeList<
                  LinkedNotificationRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'linkedOperationRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinkedOperationRuleResponse>,
            List<Map<String, dynamic>>
          >(
            linkedOperationRules,
            (value) =>
                pulumi.Input.encodeList<
                  LinkedOperationRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loggingRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoggingRuleResponse>,
            List<Map<String, dynamic>>
          >(
            loggingRules,
            (value) =>
                pulumi.Input.encodeList<
                  LoggingRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'management':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesManagementResponse,
            Map<String, dynamic>
          >(management, (value) => value.toMap()),
      'manifestLink': ?manifestLink,
      'marketplaceOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesMarketplaceOptionsResponse,
            Map<String, dynamic>
          >(marketplaceOptions, (value) => value.toMap()),
      'marketplaceType': ?marketplaceType,
      'metadata': ?metadata,
      'notifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<NotificationResponse>,
            List<Map<String, dynamic>>
          >(
            notifications,
            (value) =>
                pulumi.Input.encodeList<
                  NotificationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'onBehalfOfTokens':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeOnBehalfOfTokenResponse,
            Map<String, dynamic>
          >(onBehalfOfTokens, (value) => value.toMap()),
      'openApiConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            OpenApiConfigurationResponse,
            Map<String, dynamic>
          >(openApiConfiguration, (value) => value.toMap()),
      'policyExecutionType': ?policyExecutionType,
      'provisioningState': provisioningState,
      'quotaRule':
          ?pulumi.Input.mapOptionalInputValue<
            QuotaRuleResponse,
            Map<String, dynamic>
          >(quotaRule, (value) => value.toMap()),
      'regionality': ?regionality,
      'requestHeaderOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesRequestHeaderOptionsResponse,
            Map<String, dynamic>
          >(requestHeaderOptions, (value) => value.toMap()),
      'requiredFeatures': ?requiredFeatures,
      'resourceCache':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesResourceCacheResponse,
            Map<String, dynamic>
          >(resourceCache, (value) => value.toMap()),
      'resourceConcurrencyControlOptions':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ResourceConcurrencyControlOptionResponse>,
            Map<String, Map<String, dynamic>>
          >(
            resourceConcurrencyControlOptions,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ResourceConcurrencyControlOptionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceDeletionPolicy': ?resourceDeletionPolicy,
      'resourceGraphConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesResourceGraphConfigurationResponse,
            Map<String, dynamic>
          >(resourceGraphConfiguration, (value) => value.toMap()),
      'resourceManagementOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesResourceManagementOptionsResponse,
            Map<String, dynamic>
          >(resourceManagementOptions, (value) => value.toMap()),
      'resourceMovePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesResourceMovePolicyResponse,
            Map<String, dynamic>
          >(resourceMovePolicy, (value) => value.toMap()),
      'resourceProviderAuthorizationRules':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceProviderAuthorizationRulesResponse,
            Map<String, dynamic>
          >(resourceProviderAuthorizationRules, (value) => value.toMap()),
      'resourceQueryManagement':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesResourceQueryManagementResponse,
            Map<String, dynamic>
          >(resourceQueryManagement, (value) => value.toMap()),
      'resourceSubType': ?resourceSubType,
      'resourceTypeCommonAttributeManagement':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesResourceTypeCommonAttributeManagementResponse,
            Map<String, dynamic>
          >(resourceTypeCommonAttributeManagement, (value) => value.toMap()),
      'resourceValidation': ?resourceValidation,
      'routingRule':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesRoutingRuleResponse,
            Map<String, dynamic>
          >(routingRule, (value) => value.toMap()),
      'routingType': ?routingType,
      'serviceTreeInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceTreeInfoResponse>,
            List<Map<String, dynamic>>
          >(
            serviceTreeInfos,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceTreeInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'skuLink': ?skuLink,
      'subscriptionLifecycleNotificationSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesSubscriptionLifecycleNotificationSpecificationsResponse,
            Map<String, dynamic>
          >(
            subscriptionLifecycleNotificationSpecifications,
            (value) => value.toMap(),
          ),
      'subscriptionStateRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubscriptionStateRuleResponse>,
            List<Map<String, dynamic>>
          >(
            subscriptionStateRules,
            (value) =>
                pulumi.Input.encodeList<
                  SubscriptionStateRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'supportsTags': ?supportsTags,
      'swaggerSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<SwaggerSpecificationResponse>,
            List<Map<String, dynamic>>
          >(
            swaggerSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  SwaggerSpecificationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'templateDeploymentOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesTemplateDeploymentOptionsResponse,
            Map<String, dynamic>
          >(templateDeploymentOptions, (value) => value.toMap()),
      'templateDeploymentPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesTemplateDeploymentPolicyResponse,
            Map<String, dynamic>
          >(templateDeploymentPolicy, (value) => value.toMap()),
      'throttlingRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ThrottlingRuleResponse>,
            List<Map<String, dynamic>>
          >(
            throttlingRules,
            (value) =>
                pulumi.Input.encodeList<
                  ThrottlingRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tokenAuthConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TokenAuthConfigurationResponse,
            Map<String, dynamic>
          >(tokenAuthConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addResourceListTargetLocations: pulumi.decodeOptionalInput(
        map['addResourceListTargetLocations'],
        pulumi.decodeBool,
      ),
      additionalOptions: pulumi.decodeOptionalInput(
        map['additionalOptions'],
        pulumi.decodeString,
      ),
      allowEmptyRoleAssignments: pulumi.decodeOptionalInput(
        map['allowEmptyRoleAssignments'],
        pulumi.decodeBool,
      ),
      allowedResourceNames: pulumi.decodeOptionalInput(
        map['allowedResourceNames'],
        (value) =>
            pulumi.decodeObjectList(value, AllowedResourceNameResponse.fromMap),
      ),
      allowedTemplateDeploymentReferenceActions: pulumi.decodeOptionalInput(
        map['allowedTemplateDeploymentReferenceActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedUnauthorizedActions: pulumi.decodeOptionalInput(
        map['allowedUnauthorizedActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedUnauthorizedActionsExtensions: pulumi.decodeOptionalInput(
        map['allowedUnauthorizedActionsExtensions'],
        (value) => pulumi.decodeObjectList(
          value,
          AllowedUnauthorizedActionsExtensionResponse.fromMap,
        ),
      ),
      apiProfiles: pulumi.decodeOptionalInput(
        map['apiProfiles'],
        (value) => pulumi.decodeObjectList(value, ApiProfileResponse.fromMap),
      ),
      asyncOperationResourceTypeName: pulumi.decodeOptionalInput(
        map['asyncOperationResourceTypeName'],
        pulumi.decodeString,
      ),
      asyncTimeoutRules: pulumi.decodeOptionalInput(
        map['asyncTimeoutRules'],
        (value) =>
            pulumi.decodeObjectList(value, AsyncTimeoutRuleResponse.fromMap),
      ),
      authorizationActionMappings: pulumi.decodeOptionalInput(
        map['authorizationActionMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          AuthorizationActionMappingResponse.fromMap,
        ),
      ),
      availabilityZoneRule: pulumi.decodeOptionalObjectInput(
        map['availabilityZoneRule'],
        ResourceTypeRegistrationPropertiesAvailabilityZoneRuleResponse.fromMap,
      ),
      capacityRule: pulumi.decodeOptionalObjectInput(
        map['capacityRule'],
        ResourceTypeRegistrationPropertiesCapacityRuleResponse.fromMap,
      ),
      category: pulumi.decodeOptionalInput(
        map['category'],
        pulumi.decodeString,
      ),
      checkNameAvailabilitySpecifications: pulumi.decodeOptionalObjectInput(
        map['checkNameAvailabilitySpecifications'],
        ResourceTypeRegistrationPropertiesCheckNameAvailabilitySpecificationsResponse
            .fromMap,
      ),
      commonApiVersions: pulumi.decodeOptionalInput(
        map['commonApiVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      crossTenantTokenValidation: pulumi.decodeOptionalInput(
        map['crossTenantTokenValidation'],
        pulumi.decodeString,
      ),
      defaultApiVersion: pulumi.decodeOptionalInput(
        map['defaultApiVersion'],
        pulumi.decodeString,
      ),
      disallowedActionVerbs: pulumi.decodeOptionalInput(
        map['disallowedActionVerbs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      disallowedEndUserOperations: pulumi.decodeOptionalInput(
        map['disallowedEndUserOperations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dstsConfiguration: pulumi.decodeOptionalObjectInput(
        map['dstsConfiguration'],
        ResourceTypeRegistrationPropertiesDstsConfigurationResponse.fromMap,
      ),
      enableAsyncOperation: pulumi.decodeOptionalInput(
        map['enableAsyncOperation'],
        pulumi.decodeBool,
      ),
      enableThirdPartyS2S: pulumi.decodeOptionalInput(
        map['enableThirdPartyS2S'],
        pulumi.decodeBool,
      ),
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceTypeEndpointResponse.fromMap,
        ),
      ),
      extendedLocations: pulumi.decodeOptionalInput(
        map['extendedLocations'],
        (value) => pulumi.decodeObjectList(
          value,
          ExtendedLocationOptionsResponse.fromMap,
        ),
      ),
      extensionOptions: pulumi.decodeOptionalObjectInput(
        map['extensionOptions'],
        ResourceTypeRegistrationPropertiesExtensionOptionsResponse.fromMap,
      ),
      featuresRule: pulumi.decodeOptionalObjectInput(
        map['featuresRule'],
        ResourceTypeRegistrationPropertiesFeaturesRuleResponse.fromMap,
      ),
      frontdoorRequestMode: pulumi.decodeOptionalInput(
        map['frontdoorRequestMode'],
        pulumi.decodeString,
      ),
      groupingTag: pulumi.decodeOptionalInput(
        map['groupingTag'],
        pulumi.decodeString,
      ),
      identityManagement: pulumi.decodeOptionalObjectInput(
        map['identityManagement'],
        ResourceTypeRegistrationPropertiesIdentityManagementResponse.fromMap,
      ),
      isPureProxy: pulumi.decodeOptionalInput(
        map['isPureProxy'],
        pulumi.decodeBool,
      ),
      legacyName: pulumi.decodeOptionalInput(
        map['legacyName'],
        pulumi.decodeString,
      ),
      legacyNames: pulumi.decodeOptionalInput(
        map['legacyNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      legacyPolicy: pulumi.decodeOptionalObjectInput(
        map['legacyPolicy'],
        ResourceTypeRegistrationPropertiesLegacyPolicyResponse.fromMap,
      ),
      linkedAccessChecks: pulumi.decodeOptionalInput(
        map['linkedAccessChecks'],
        (value) =>
            pulumi.decodeObjectList(value, LinkedAccessCheckResponse.fromMap),
      ),
      linkedNotificationRules: pulumi.decodeOptionalInput(
        map['linkedNotificationRules'],
        (value) => pulumi.decodeObjectList(
          value,
          LinkedNotificationRuleResponse.fromMap,
        ),
      ),
      linkedOperationRules: pulumi.decodeOptionalInput(
        map['linkedOperationRules'],
        (value) =>
            pulumi.decodeObjectList(value, LinkedOperationRuleResponse.fromMap),
      ),
      loggingRules: pulumi.decodeOptionalInput(
        map['loggingRules'],
        (value) => pulumi.decodeObjectList(value, LoggingRuleResponse.fromMap),
      ),
      management: pulumi.decodeOptionalObjectInput(
        map['management'],
        ResourceTypeRegistrationPropertiesManagementResponse.fromMap,
      ),
      manifestLink: pulumi.decodeOptionalInput(
        map['manifestLink'],
        pulumi.decodeString,
      ),
      marketplaceOptions: pulumi.decodeOptionalObjectInput(
        map['marketplaceOptions'],
        ResourceTypeRegistrationPropertiesMarketplaceOptionsResponse.fromMap,
      ),
      marketplaceType: pulumi.decodeOptionalInput(
        map['marketplaceType'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(map['metadata'], (value) => value),
      notifications: pulumi.decodeOptionalInput(
        map['notifications'],
        (value) => pulumi.decodeObjectList(value, NotificationResponse.fromMap),
      ),
      onBehalfOfTokens: pulumi.decodeOptionalObjectInput(
        map['onBehalfOfTokens'],
        ResourceTypeOnBehalfOfTokenResponse.fromMap,
      ),
      openApiConfiguration: pulumi.decodeOptionalObjectInput(
        map['openApiConfiguration'],
        OpenApiConfigurationResponse.fromMap,
      ),
      policyExecutionType: pulumi.decodeOptionalInput(
        map['policyExecutionType'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      quotaRule: pulumi.decodeOptionalObjectInput(
        map['quotaRule'],
        QuotaRuleResponse.fromMap,
      ),
      regionality: pulumi.decodeOptionalInput(
        map['regionality'],
        pulumi.decodeString,
      ),
      requestHeaderOptions: pulumi.decodeOptionalObjectInput(
        map['requestHeaderOptions'],
        ResourceTypeRegistrationPropertiesRequestHeaderOptionsResponse.fromMap,
      ),
      requiredFeatures: pulumi.decodeOptionalInput(
        map['requiredFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceCache: pulumi.decodeOptionalObjectInput(
        map['resourceCache'],
        ResourceTypeRegistrationPropertiesResourceCacheResponse.fromMap,
      ),
      resourceConcurrencyControlOptions: pulumi.decodeOptionalInput(
        map['resourceConcurrencyControlOptions'],
        (value) => pulumi.decodeObjectMap(
          value,
          ResourceConcurrencyControlOptionResponse.fromMap,
        ),
      ),
      resourceDeletionPolicy: pulumi.decodeOptionalInput(
        map['resourceDeletionPolicy'],
        pulumi.decodeString,
      ),
      resourceGraphConfiguration: pulumi.decodeOptionalObjectInput(
        map['resourceGraphConfiguration'],
        ResourceTypeRegistrationPropertiesResourceGraphConfigurationResponse
            .fromMap,
      ),
      resourceManagementOptions: pulumi.decodeOptionalObjectInput(
        map['resourceManagementOptions'],
        ResourceTypeRegistrationPropertiesResourceManagementOptionsResponse
            .fromMap,
      ),
      resourceMovePolicy: pulumi.decodeOptionalObjectInput(
        map['resourceMovePolicy'],
        ResourceTypeRegistrationPropertiesResourceMovePolicyResponse.fromMap,
      ),
      resourceProviderAuthorizationRules: pulumi.decodeOptionalObjectInput(
        map['resourceProviderAuthorizationRules'],
        ResourceProviderAuthorizationRulesResponse.fromMap,
      ),
      resourceQueryManagement: pulumi.decodeOptionalObjectInput(
        map['resourceQueryManagement'],
        ResourceTypeRegistrationPropertiesResourceQueryManagementResponse
            .fromMap,
      ),
      resourceSubType: pulumi.decodeOptionalInput(
        map['resourceSubType'],
        pulumi.decodeString,
      ),
      resourceTypeCommonAttributeManagement: pulumi.decodeOptionalObjectInput(
        map['resourceTypeCommonAttributeManagement'],
        ResourceTypeRegistrationPropertiesResourceTypeCommonAttributeManagementResponse
            .fromMap,
      ),
      resourceValidation: pulumi.decodeOptionalInput(
        map['resourceValidation'],
        pulumi.decodeString,
      ),
      routingRule: pulumi.decodeOptionalObjectInput(
        map['routingRule'],
        ResourceTypeRegistrationPropertiesRoutingRuleResponse.fromMap,
      ),
      routingType: pulumi.decodeOptionalInput(
        map['routingType'],
        pulumi.decodeString,
      ),
      serviceTreeInfos: pulumi.decodeOptionalInput(
        map['serviceTreeInfos'],
        (value) =>
            pulumi.decodeObjectList(value, ServiceTreeInfoResponse.fromMap),
      ),
      skuLink: pulumi.decodeOptionalInput(map['skuLink'], pulumi.decodeString),
      subscriptionLifecycleNotificationSpecifications: pulumi
          .decodeOptionalObjectInput(
            map['subscriptionLifecycleNotificationSpecifications'],
            ResourceTypeRegistrationPropertiesSubscriptionLifecycleNotificationSpecificationsResponse
                .fromMap,
          ),
      subscriptionStateRules: pulumi.decodeOptionalInput(
        map['subscriptionStateRules'],
        (value) => pulumi.decodeObjectList(
          value,
          SubscriptionStateRuleResponse.fromMap,
        ),
      ),
      supportsTags: pulumi.decodeOptionalInput(
        map['supportsTags'],
        pulumi.decodeBool,
      ),
      swaggerSpecifications: pulumi.decodeOptionalInput(
        map['swaggerSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          SwaggerSpecificationResponse.fromMap,
        ),
      ),
      templateDeploymentOptions: pulumi.decodeOptionalObjectInput(
        map['templateDeploymentOptions'],
        ResourceTypeRegistrationPropertiesTemplateDeploymentOptionsResponse
            .fromMap,
      ),
      templateDeploymentPolicy: pulumi.decodeOptionalObjectInput(
        map['templateDeploymentPolicy'],
        ResourceTypeRegistrationPropertiesTemplateDeploymentPolicyResponse
            .fromMap,
      ),
      throttlingRules: pulumi.decodeOptionalInput(
        map['throttlingRules'],
        (value) =>
            pulumi.decodeObjectList(value, ThrottlingRuleResponse.fromMap),
      ),
      tokenAuthConfiguration: pulumi.decodeOptionalObjectInput(
        map['tokenAuthConfiguration'],
        TokenAuthConfigurationResponse.fromMap,
      ),
    );
  }
}

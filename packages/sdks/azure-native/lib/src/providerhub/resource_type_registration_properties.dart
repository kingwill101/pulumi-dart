// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allowed_resource_name.dart';
import 'allowed_unauthorized_actions_extension.dart';
import 'api_profile.dart';
import 'async_timeout_rule.dart';
import 'authorization_action_mapping.dart';
import 'extended_location_options.dart';
import 'linked_access_check.dart';
import 'linked_notification_rule.dart';
import 'linked_operation_rule.dart';
import 'logging_rule.dart';
import 'marketplace_type.dart';
import 'notification.dart';
import 'open_api_configuration.dart';
import 'quota_rule.dart';
import 'resource_concurrency_control_option.dart';
import 'resource_provider_authorization_rules.dart';
import 'resource_type_endpoint.dart';
import 'resource_type_on_behalf_of_token.dart';
import 'resource_type_registration_properties_availability_zone_rule.dart';
import 'resource_type_registration_properties_capacity_rule.dart';
import 'resource_type_registration_properties_check_name_availability_specifications.dart';
import 'resource_type_registration_properties_dsts_configuration.dart';
import 'resource_type_registration_properties_extension_options.dart';
import 'resource_type_registration_properties_features_rule.dart';
import 'resource_type_registration_properties_identity_management.dart';
import 'resource_type_registration_properties_legacy_policy.dart';
import 'resource_type_registration_properties_management.dart';
import 'resource_type_registration_properties_marketplace_options.dart';
import 'resource_type_registration_properties_request_header_options.dart';
import 'resource_type_registration_properties_resource_cache.dart';
import 'resource_type_registration_properties_resource_graph_configuration.dart';
import 'resource_type_registration_properties_resource_management_options.dart';
import 'resource_type_registration_properties_resource_move_policy.dart';
import 'resource_type_registration_properties_resource_query_management.dart';
import 'resource_type_registration_properties_resource_type_common_attribute_management.dart';
import 'resource_type_registration_properties_routing_rule.dart';
import 'resource_type_registration_properties_subscription_lifecycle_notification_specifications.dart';
import 'resource_type_registration_properties_template_deployment_options.dart';
import 'resource_type_registration_properties_template_deployment_policy.dart';
import 'service_tree_info.dart';
import 'subscription_state_rule.dart';
import 'swagger_specification.dart';
import 'throttling_rule.dart';
import 'token_auth_configuration.dart';

class const ResourceTypeRegistrationProperties({
  /// Add resource list target locations?
  final pulumi.Input<bool?>? addResourceListTargetLocations,

  /// The additional options.
  final pulumi.Input<dynamic>? additionalOptions,

  /// The allow empty role assignments.
  final pulumi.Input<bool?>? allowEmptyRoleAssignments,

  /// The allowed resource names.
  final pulumi.Input<List<AllowedResourceName>?>? allowedResourceNames,

  /// Allowed template deployment reference actions.
  final pulumi.Input<List<String>?>? allowedTemplateDeploymentReferenceActions,

  /// The allowed unauthorized actions.
  final pulumi.Input<List<String>?>? allowedUnauthorizedActions,

  /// The allowed unauthorized actions extensions.
  final pulumi.Input<List<AllowedUnauthorizedActionsExtension>?>?
  allowedUnauthorizedActionsExtensions,

  /// The api profiles.
  final pulumi.Input<List<ApiProfile>?>? apiProfiles,

  /// The async operation resource type name.
  final pulumi.Input<String?>? asyncOperationResourceTypeName,

  /// Async timeout rules
  final pulumi.Input<List<AsyncTimeoutRule>?>? asyncTimeoutRules,

  /// The authorization action mappings
  final pulumi.Input<List<AuthorizationActionMapping>?>?
  authorizationActionMappings,

  /// The availability zone rule.
  final pulumi.Input<ResourceTypeRegistrationPropertiesAvailabilityZoneRule?>?
  availabilityZoneRule,

  /// Capacity rule.
  final pulumi.Input<ResourceTypeRegistrationPropertiesCapacityRule?>?
  capacityRule,

  /// The category.
  final pulumi.Input<dynamic>? category,

  /// The check name availability specifications.
  final pulumi.Input<
    ResourceTypeRegistrationPropertiesCheckNameAvailabilitySpecifications?
  >?
  checkNameAvailabilitySpecifications,

  /// Common API versions for the resource type.
  final pulumi.Input<List<String>?>? commonApiVersions,

  /// The cross tenant token validation.
  final pulumi.Input<dynamic>? crossTenantTokenValidation,

  /// The default api version.
  final pulumi.Input<String?>? defaultApiVersion,

  /// The disallowed action verbs.
  final pulumi.Input<List<String>?>? disallowedActionVerbs,

  /// The disallowed end user operations.
  final pulumi.Input<List<String>?>? disallowedEndUserOperations,

  /// The dsts configuration.
  final pulumi.Input<ResourceTypeRegistrationPropertiesDstsConfiguration?>?
  dstsConfiguration,

  /// Whether async operation is enabled.
  final pulumi.Input<bool?>? enableAsyncOperation,

  /// Whether third party S2S is enabled.
  final pulumi.Input<bool?>? enableThirdPartyS2S,

  /// The extensions.
  final pulumi.Input<List<ResourceTypeEndpoint>?>? endpoints,

  /// The extended locations.
  final pulumi.Input<List<ExtendedLocationOptions>?>? extendedLocations,

  /// The extension options.
  final pulumi.Input<ResourceTypeRegistrationPropertiesExtensionOptions?>?
  extensionOptions,

  /// The features rule.
  final pulumi.Input<ResourceTypeRegistrationPropertiesFeaturesRule?>?
  featuresRule,

  /// The frontdoor request mode.
  final pulumi.Input<dynamic>? frontdoorRequestMode,

  /// Grouping tag.
  final pulumi.Input<String?>? groupingTag,

  /// The identity management.
  final pulumi.Input<ResourceTypeRegistrationPropertiesIdentityManagement?>?
  identityManagement,

  /// Whether it is pure proxy.
  final pulumi.Input<bool?>? isPureProxy,

  /// The legacy name.
  final pulumi.Input<String?>? legacyName,

  /// The legacy names.
  final pulumi.Input<List<String>?>? legacyNames,

  /// The legacy policy.
  final pulumi.Input<ResourceTypeRegistrationPropertiesLegacyPolicy?>?
  legacyPolicy,

  /// The linked access checks.
  final pulumi.Input<List<LinkedAccessCheck>?>? linkedAccessChecks,

  /// The linked notification rules.
  final pulumi.Input<List<LinkedNotificationRule>?>? linkedNotificationRules,

  /// The linked operation rules.
  final pulumi.Input<List<LinkedOperationRule>?>? linkedOperationRules,

  /// The logging rules.
  final pulumi.Input<List<LoggingRule>?>? loggingRules,

  /// The resource provider management.
  final pulumi.Input<ResourceTypeRegistrationPropertiesManagement?>? management,

  /// Manifest link.
  final pulumi.Input<String?>? manifestLink,

  /// Marketplace options.
  final pulumi.Input<ResourceTypeRegistrationPropertiesMarketplaceOptions?>?
  marketplaceOptions,

  /// The marketplace type.
  final pulumi.Input<MarketplaceType?>? marketplaceType,

  /// The metadata.
  final pulumi.Input<dynamic>? metadata,

  /// The notifications.
  final pulumi.Input<List<Notification>?>? notifications,

  /// The on behalf of tokens.
  final pulumi.Input<ResourceTypeOnBehalfOfToken?>? onBehalfOfTokens,

  /// The open api configuration.
  final pulumi.Input<OpenApiConfiguration?>? openApiConfiguration,

  /// The policy execution type.
  final pulumi.Input<dynamic>? policyExecutionType,

  /// The quota rule.
  final pulumi.Input<QuotaRule?>? quotaRule,

  /// The regionality.
  final pulumi.Input<dynamic>? regionality,

  /// The request header options.
  final pulumi.Input<ResourceTypeRegistrationPropertiesRequestHeaderOptions?>?
  requestHeaderOptions,

  /// The required features.
  final pulumi.Input<List<String>?>? requiredFeatures,

  /// Resource cache options.
  final pulumi.Input<ResourceTypeRegistrationPropertiesResourceCache?>?
  resourceCache,

  /// The resource concurrency control options.
  final pulumi.Input<Map<String, ResourceConcurrencyControlOption>?>?
  resourceConcurrencyControlOptions,

  /// The resource deletion policy.
  final pulumi.Input<dynamic>? resourceDeletionPolicy,

  /// The resource graph configuration.
  final pulumi.Input<
    ResourceTypeRegistrationPropertiesResourceGraphConfiguration?
  >?
  resourceGraphConfiguration,

  /// Resource management options.
  final pulumi.Input<
    ResourceTypeRegistrationPropertiesResourceManagementOptions?
  >?
  resourceManagementOptions,

  /// The resource move policy.
  final pulumi.Input<ResourceTypeRegistrationPropertiesResourceMovePolicy?>?
  resourceMovePolicy,

  /// The resource provider authorization rules.
  final pulumi.Input<ResourceProviderAuthorizationRules?>?
  resourceProviderAuthorizationRules,

  /// Resource query management options.
  final pulumi.Input<
    ResourceTypeRegistrationPropertiesResourceQueryManagement?
  >?
  resourceQueryManagement,

  /// The resource sub type.
  final pulumi.Input<dynamic>? resourceSubType,

  /// Resource type common attribute management.
  final pulumi.Input<
    ResourceTypeRegistrationPropertiesResourceTypeCommonAttributeManagement?
  >?
  resourceTypeCommonAttributeManagement,

  /// The resource validation.
  final pulumi.Input<dynamic>? resourceValidation,

  /// Routing rule.
  final pulumi.Input<ResourceTypeRegistrationPropertiesRoutingRule?>?
  routingRule,

  /// The resource routing type.
  final pulumi.Input<dynamic>? routingType,

  /// The service tree infos.
  final pulumi.Input<List<ServiceTreeInfo>?>? serviceTreeInfos,

  /// The sku link.
  final pulumi.Input<String?>? skuLink,

  /// The subscription lifecycle notification specifications.
  final pulumi.Input<
    ResourceTypeRegistrationPropertiesSubscriptionLifecycleNotificationSpecifications?
  >?
  subscriptionLifecycleNotificationSpecifications,

  /// The subscription state rules.
  final pulumi.Input<List<SubscriptionStateRule>?>? subscriptionStateRules,

  /// Whether tags are supported.
  final pulumi.Input<bool?>? supportsTags,

  /// The swagger specifications.
  final pulumi.Input<List<SwaggerSpecification>?>? swaggerSpecifications,

  /// The template deployment options.
  final pulumi.Input<
    ResourceTypeRegistrationPropertiesTemplateDeploymentOptions?
  >?
  templateDeploymentOptions,

  /// The template deployment policy.
  final pulumi.Input<
    ResourceTypeRegistrationPropertiesTemplateDeploymentPolicy?
  >?
  templateDeploymentPolicy,

  /// The throttling rules.
  final pulumi.Input<List<ThrottlingRule>?>? throttlingRules,

  /// The token auth configuration.
  final pulumi.Input<TokenAuthConfiguration?>? tokenAuthConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addResourceListTargetLocations': ?addResourceListTargetLocations,
      'additionalOptions': ?additionalOptions,
      'allowEmptyRoleAssignments': ?allowEmptyRoleAssignments,
      'allowedResourceNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<AllowedResourceName>,
            List<Map<String, dynamic>>
          >(
            allowedResourceNames,
            (value) =>
                pulumi.Input.encodeList<
                  AllowedResourceName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'allowedTemplateDeploymentReferenceActions':
          ?allowedTemplateDeploymentReferenceActions,
      'allowedUnauthorizedActions': ?allowedUnauthorizedActions,
      'allowedUnauthorizedActionsExtensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AllowedUnauthorizedActionsExtension>,
            List<Map<String, dynamic>>
          >(
            allowedUnauthorizedActionsExtensions,
            (value) =>
                pulumi.Input.encodeList<
                  AllowedUnauthorizedActionsExtension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiProfiles':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiProfile>,
            List<Map<String, dynamic>>
          >(
            apiProfiles,
            (value) =>
                pulumi.Input.encodeList<ApiProfile, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'asyncOperationResourceTypeName': ?asyncOperationResourceTypeName,
      'asyncTimeoutRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<AsyncTimeoutRule>,
            List<Map<String, dynamic>>
          >(
            asyncTimeoutRules,
            (value) =>
                pulumi.Input.encodeList<AsyncTimeoutRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'authorizationActionMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthorizationActionMapping>,
            List<Map<String, dynamic>>
          >(
            authorizationActionMappings,
            (value) =>
                pulumi.Input.encodeList<
                  AuthorizationActionMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'availabilityZoneRule':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesAvailabilityZoneRule,
            Map<String, dynamic>
          >(availabilityZoneRule, (value) => value.toMap()),
      'capacityRule':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesCapacityRule,
            Map<String, dynamic>
          >(capacityRule, (value) => value.toMap()),
      'category': ?category,
      'checkNameAvailabilitySpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesCheckNameAvailabilitySpecifications,
            Map<String, dynamic>
          >(checkNameAvailabilitySpecifications, (value) => value.toMap()),
      'commonApiVersions': ?commonApiVersions,
      'crossTenantTokenValidation': ?crossTenantTokenValidation,
      'defaultApiVersion': ?defaultApiVersion,
      'disallowedActionVerbs': ?disallowedActionVerbs,
      'disallowedEndUserOperations': ?disallowedEndUserOperations,
      'dstsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesDstsConfiguration,
            Map<String, dynamic>
          >(dstsConfiguration, (value) => value.toMap()),
      'enableAsyncOperation': ?enableAsyncOperation,
      'enableThirdPartyS2S': ?enableThirdPartyS2S,
      'endpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceTypeEndpoint>,
            List<Map<String, dynamic>>
          >(
            endpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceTypeEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'extendedLocations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExtendedLocationOptions>,
            List<Map<String, dynamic>>
          >(
            extendedLocations,
            (value) =>
                pulumi.Input.encodeList<
                  ExtendedLocationOptions,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'extensionOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesExtensionOptions,
            Map<String, dynamic>
          >(extensionOptions, (value) => value.toMap()),
      'featuresRule':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesFeaturesRule,
            Map<String, dynamic>
          >(featuresRule, (value) => value.toMap()),
      'frontdoorRequestMode': ?frontdoorRequestMode,
      'groupingTag': ?groupingTag,
      'identityManagement':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesIdentityManagement,
            Map<String, dynamic>
          >(identityManagement, (value) => value.toMap()),
      'isPureProxy': ?isPureProxy,
      'legacyName': ?legacyName,
      'legacyNames': ?legacyNames,
      'legacyPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesLegacyPolicy,
            Map<String, dynamic>
          >(legacyPolicy, (value) => value.toMap()),
      'linkedAccessChecks':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinkedAccessCheck>,
            List<Map<String, dynamic>>
          >(
            linkedAccessChecks,
            (value) =>
                pulumi.Input.encodeList<
                  LinkedAccessCheck,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'linkedNotificationRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinkedNotificationRule>,
            List<Map<String, dynamic>>
          >(
            linkedNotificationRules,
            (value) =>
                pulumi.Input.encodeList<
                  LinkedNotificationRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'linkedOperationRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinkedOperationRule>,
            List<Map<String, dynamic>>
          >(
            linkedOperationRules,
            (value) =>
                pulumi.Input.encodeList<
                  LinkedOperationRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loggingRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoggingRule>,
            List<Map<String, dynamic>>
          >(
            loggingRules,
            (value) =>
                pulumi.Input.encodeList<LoggingRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'management':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesManagement,
            Map<String, dynamic>
          >(management, (value) => value.toMap()),
      'manifestLink': ?manifestLink,
      'marketplaceOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesMarketplaceOptions,
            Map<String, dynamic>
          >(marketplaceOptions, (value) => value.toMap()),
      'marketplaceType':
          ?pulumi.Input.mapOptionalInputValue<MarketplaceType, String>(
            marketplaceType,
            (value) => value.wireValue,
          ),
      'metadata': ?metadata,
      'notifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<Notification>,
            List<Map<String, dynamic>>
          >(
            notifications,
            (value) =>
                pulumi.Input.encodeList<Notification, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'onBehalfOfTokens':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeOnBehalfOfToken,
            Map<String, dynamic>
          >(onBehalfOfTokens, (value) => value.toMap()),
      'openApiConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            OpenApiConfiguration,
            Map<String, dynamic>
          >(openApiConfiguration, (value) => value.toMap()),
      'policyExecutionType': ?policyExecutionType,
      'quotaRule':
          ?pulumi.Input.mapOptionalInputValue<QuotaRule, Map<String, dynamic>>(
            quotaRule,
            (value) => value.toMap(),
          ),
      'regionality': ?regionality,
      'requestHeaderOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesRequestHeaderOptions,
            Map<String, dynamic>
          >(requestHeaderOptions, (value) => value.toMap()),
      'requiredFeatures': ?requiredFeatures,
      'resourceCache':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesResourceCache,
            Map<String, dynamic>
          >(resourceCache, (value) => value.toMap()),
      'resourceConcurrencyControlOptions':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ResourceConcurrencyControlOption>,
            Map<String, Map<String, dynamic>>
          >(
            resourceConcurrencyControlOptions,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ResourceConcurrencyControlOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceDeletionPolicy': ?resourceDeletionPolicy,
      'resourceGraphConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesResourceGraphConfiguration,
            Map<String, dynamic>
          >(resourceGraphConfiguration, (value) => value.toMap()),
      'resourceManagementOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesResourceManagementOptions,
            Map<String, dynamic>
          >(resourceManagementOptions, (value) => value.toMap()),
      'resourceMovePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesResourceMovePolicy,
            Map<String, dynamic>
          >(resourceMovePolicy, (value) => value.toMap()),
      'resourceProviderAuthorizationRules':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceProviderAuthorizationRules,
            Map<String, dynamic>
          >(resourceProviderAuthorizationRules, (value) => value.toMap()),
      'resourceQueryManagement':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesResourceQueryManagement,
            Map<String, dynamic>
          >(resourceQueryManagement, (value) => value.toMap()),
      'resourceSubType': ?resourceSubType,
      'resourceTypeCommonAttributeManagement':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesResourceTypeCommonAttributeManagement,
            Map<String, dynamic>
          >(resourceTypeCommonAttributeManagement, (value) => value.toMap()),
      'resourceValidation': ?resourceValidation,
      'routingRule':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesRoutingRule,
            Map<String, dynamic>
          >(routingRule, (value) => value.toMap()),
      'routingType': ?routingType,
      'serviceTreeInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceTreeInfo>,
            List<Map<String, dynamic>>
          >(
            serviceTreeInfos,
            (value) =>
                pulumi.Input.encodeList<ServiceTreeInfo, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'skuLink': ?skuLink,
      'subscriptionLifecycleNotificationSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesSubscriptionLifecycleNotificationSpecifications,
            Map<String, dynamic>
          >(
            subscriptionLifecycleNotificationSpecifications,
            (value) => value.toMap(),
          ),
      'subscriptionStateRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubscriptionStateRule>,
            List<Map<String, dynamic>>
          >(
            subscriptionStateRules,
            (value) =>
                pulumi.Input.encodeList<
                  SubscriptionStateRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'supportsTags': ?supportsTags,
      'swaggerSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<SwaggerSpecification>,
            List<Map<String, dynamic>>
          >(
            swaggerSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  SwaggerSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'templateDeploymentOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesTemplateDeploymentOptions,
            Map<String, dynamic>
          >(templateDeploymentOptions, (value) => value.toMap()),
      'templateDeploymentPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesTemplateDeploymentPolicy,
            Map<String, dynamic>
          >(templateDeploymentPolicy, (value) => value.toMap()),
      'throttlingRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ThrottlingRule>,
            List<Map<String, dynamic>>
          >(
            throttlingRules,
            (value) =>
                pulumi.Input.encodeList<ThrottlingRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tokenAuthConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TokenAuthConfiguration,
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
        (value) => value,
      ),
      allowEmptyRoleAssignments: pulumi.decodeOptionalInput(
        map['allowEmptyRoleAssignments'],
        pulumi.decodeBool,
      ),
      allowedResourceNames: pulumi.decodeOptionalInput(
        map['allowedResourceNames'],
        (value) => pulumi.decodeObjectList(value, AllowedResourceName.fromMap),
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
          AllowedUnauthorizedActionsExtension.fromMap,
        ),
      ),
      apiProfiles: pulumi.decodeOptionalInput(
        map['apiProfiles'],
        (value) => pulumi.decodeObjectList(value, ApiProfile.fromMap),
      ),
      asyncOperationResourceTypeName: pulumi.decodeOptionalInput(
        map['asyncOperationResourceTypeName'],
        pulumi.decodeString,
      ),
      asyncTimeoutRules: pulumi.decodeOptionalInput(
        map['asyncTimeoutRules'],
        (value) => pulumi.decodeObjectList(value, AsyncTimeoutRule.fromMap),
      ),
      authorizationActionMappings: pulumi.decodeOptionalInput(
        map['authorizationActionMappings'],
        (value) =>
            pulumi.decodeObjectList(value, AuthorizationActionMapping.fromMap),
      ),
      availabilityZoneRule: pulumi.decodeOptionalObjectInput(
        map['availabilityZoneRule'],
        ResourceTypeRegistrationPropertiesAvailabilityZoneRule.fromMap,
      ),
      capacityRule: pulumi.decodeOptionalObjectInput(
        map['capacityRule'],
        ResourceTypeRegistrationPropertiesCapacityRule.fromMap,
      ),
      category: pulumi.decodeOptionalInput(map['category'], (value) => value),
      checkNameAvailabilitySpecifications: pulumi.decodeOptionalObjectInput(
        map['checkNameAvailabilitySpecifications'],
        ResourceTypeRegistrationPropertiesCheckNameAvailabilitySpecifications
            .fromMap,
      ),
      commonApiVersions: pulumi.decodeOptionalInput(
        map['commonApiVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      crossTenantTokenValidation: pulumi.decodeOptionalInput(
        map['crossTenantTokenValidation'],
        (value) => value,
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
        ResourceTypeRegistrationPropertiesDstsConfiguration.fromMap,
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
        (value) => pulumi.decodeObjectList(value, ResourceTypeEndpoint.fromMap),
      ),
      extendedLocations: pulumi.decodeOptionalInput(
        map['extendedLocations'],
        (value) =>
            pulumi.decodeObjectList(value, ExtendedLocationOptions.fromMap),
      ),
      extensionOptions: pulumi.decodeOptionalObjectInput(
        map['extensionOptions'],
        ResourceTypeRegistrationPropertiesExtensionOptions.fromMap,
      ),
      featuresRule: pulumi.decodeOptionalObjectInput(
        map['featuresRule'],
        ResourceTypeRegistrationPropertiesFeaturesRule.fromMap,
      ),
      frontdoorRequestMode: pulumi.decodeOptionalInput(
        map['frontdoorRequestMode'],
        (value) => value,
      ),
      groupingTag: pulumi.decodeOptionalInput(
        map['groupingTag'],
        pulumi.decodeString,
      ),
      identityManagement: pulumi.decodeOptionalObjectInput(
        map['identityManagement'],
        ResourceTypeRegistrationPropertiesIdentityManagement.fromMap,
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
        ResourceTypeRegistrationPropertiesLegacyPolicy.fromMap,
      ),
      linkedAccessChecks: pulumi.decodeOptionalInput(
        map['linkedAccessChecks'],
        (value) => pulumi.decodeObjectList(value, LinkedAccessCheck.fromMap),
      ),
      linkedNotificationRules: pulumi.decodeOptionalInput(
        map['linkedNotificationRules'],
        (value) =>
            pulumi.decodeObjectList(value, LinkedNotificationRule.fromMap),
      ),
      linkedOperationRules: pulumi.decodeOptionalInput(
        map['linkedOperationRules'],
        (value) => pulumi.decodeObjectList(value, LinkedOperationRule.fromMap),
      ),
      loggingRules: pulumi.decodeOptionalInput(
        map['loggingRules'],
        (value) => pulumi.decodeObjectList(value, LoggingRule.fromMap),
      ),
      management: pulumi.decodeOptionalObjectInput(
        map['management'],
        ResourceTypeRegistrationPropertiesManagement.fromMap,
      ),
      manifestLink: pulumi.decodeOptionalInput(
        map['manifestLink'],
        pulumi.decodeString,
      ),
      marketplaceOptions: pulumi.decodeOptionalObjectInput(
        map['marketplaceOptions'],
        ResourceTypeRegistrationPropertiesMarketplaceOptions.fromMap,
      ),
      marketplaceType: pulumi.decodeEnumOptionalInput(
        map['marketplaceType'],
        MarketplaceType.fromValue,
      ),
      metadata: pulumi.decodeOptionalInput(map['metadata'], (value) => value),
      notifications: pulumi.decodeOptionalInput(
        map['notifications'],
        (value) => pulumi.decodeObjectList(value, Notification.fromMap),
      ),
      onBehalfOfTokens: pulumi.decodeOptionalObjectInput(
        map['onBehalfOfTokens'],
        ResourceTypeOnBehalfOfToken.fromMap,
      ),
      openApiConfiguration: pulumi.decodeOptionalObjectInput(
        map['openApiConfiguration'],
        OpenApiConfiguration.fromMap,
      ),
      policyExecutionType: pulumi.decodeOptionalInput(
        map['policyExecutionType'],
        (value) => value,
      ),
      quotaRule: pulumi.decodeOptionalObjectInput(
        map['quotaRule'],
        QuotaRule.fromMap,
      ),
      regionality: pulumi.decodeOptionalInput(
        map['regionality'],
        (value) => value,
      ),
      requestHeaderOptions: pulumi.decodeOptionalObjectInput(
        map['requestHeaderOptions'],
        ResourceTypeRegistrationPropertiesRequestHeaderOptions.fromMap,
      ),
      requiredFeatures: pulumi.decodeOptionalInput(
        map['requiredFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceCache: pulumi.decodeOptionalObjectInput(
        map['resourceCache'],
        ResourceTypeRegistrationPropertiesResourceCache.fromMap,
      ),
      resourceConcurrencyControlOptions: pulumi.decodeOptionalInput(
        map['resourceConcurrencyControlOptions'],
        (value) => pulumi.decodeObjectMap(
          value,
          ResourceConcurrencyControlOption.fromMap,
        ),
      ),
      resourceDeletionPolicy: pulumi.decodeOptionalInput(
        map['resourceDeletionPolicy'],
        (value) => value,
      ),
      resourceGraphConfiguration: pulumi.decodeOptionalObjectInput(
        map['resourceGraphConfiguration'],
        ResourceTypeRegistrationPropertiesResourceGraphConfiguration.fromMap,
      ),
      resourceManagementOptions: pulumi.decodeOptionalObjectInput(
        map['resourceManagementOptions'],
        ResourceTypeRegistrationPropertiesResourceManagementOptions.fromMap,
      ),
      resourceMovePolicy: pulumi.decodeOptionalObjectInput(
        map['resourceMovePolicy'],
        ResourceTypeRegistrationPropertiesResourceMovePolicy.fromMap,
      ),
      resourceProviderAuthorizationRules: pulumi.decodeOptionalObjectInput(
        map['resourceProviderAuthorizationRules'],
        ResourceProviderAuthorizationRules.fromMap,
      ),
      resourceQueryManagement: pulumi.decodeOptionalObjectInput(
        map['resourceQueryManagement'],
        ResourceTypeRegistrationPropertiesResourceQueryManagement.fromMap,
      ),
      resourceSubType: pulumi.decodeOptionalInput(
        map['resourceSubType'],
        (value) => value,
      ),
      resourceTypeCommonAttributeManagement: pulumi.decodeOptionalObjectInput(
        map['resourceTypeCommonAttributeManagement'],
        ResourceTypeRegistrationPropertiesResourceTypeCommonAttributeManagement
            .fromMap,
      ),
      resourceValidation: pulumi.decodeOptionalInput(
        map['resourceValidation'],
        (value) => value,
      ),
      routingRule: pulumi.decodeOptionalObjectInput(
        map['routingRule'],
        ResourceTypeRegistrationPropertiesRoutingRule.fromMap,
      ),
      routingType: pulumi.decodeOptionalInput(
        map['routingType'],
        (value) => value,
      ),
      serviceTreeInfos: pulumi.decodeOptionalInput(
        map['serviceTreeInfos'],
        (value) => pulumi.decodeObjectList(value, ServiceTreeInfo.fromMap),
      ),
      skuLink: pulumi.decodeOptionalInput(map['skuLink'], pulumi.decodeString),
      subscriptionLifecycleNotificationSpecifications: pulumi
          .decodeOptionalObjectInput(
            map['subscriptionLifecycleNotificationSpecifications'],
            ResourceTypeRegistrationPropertiesSubscriptionLifecycleNotificationSpecifications
                .fromMap,
          ),
      subscriptionStateRules: pulumi.decodeOptionalInput(
        map['subscriptionStateRules'],
        (value) =>
            pulumi.decodeObjectList(value, SubscriptionStateRule.fromMap),
      ),
      supportsTags: pulumi.decodeOptionalInput(
        map['supportsTags'],
        pulumi.decodeBool,
      ),
      swaggerSpecifications: pulumi.decodeOptionalInput(
        map['swaggerSpecifications'],
        (value) => pulumi.decodeObjectList(value, SwaggerSpecification.fromMap),
      ),
      templateDeploymentOptions: pulumi.decodeOptionalObjectInput(
        map['templateDeploymentOptions'],
        ResourceTypeRegistrationPropertiesTemplateDeploymentOptions.fromMap,
      ),
      templateDeploymentPolicy: pulumi.decodeOptionalObjectInput(
        map['templateDeploymentPolicy'],
        ResourceTypeRegistrationPropertiesTemplateDeploymentPolicy.fromMap,
      ),
      throttlingRules: pulumi.decodeOptionalInput(
        map['throttlingRules'],
        (value) => pulumi.decodeObjectList(value, ThrottlingRule.fromMap),
      ),
      tokenAuthConfiguration: pulumi.decodeOptionalObjectInput(
        map['tokenAuthConfiguration'],
        TokenAuthConfiguration.fromMap,
      ),
    );
  }
}

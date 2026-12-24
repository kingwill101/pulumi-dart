// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fanout_linked_notification_rule_response.dart';
import 'notification_response.dart';
import 'provider_registration_properties_private_resource_provider_configuration_response.dart';
import 'provider_registration_properties_provider_hub_metadata_response.dart';
import 'provider_registration_properties_subscription_lifecycle_notification_specifications_response.dart';
import 'resource_hydration_account_response.dart';
import 'resource_provider_authorization_response.dart';
import 'resource_provider_authorization_rules_response.dart';
import 'resource_provider_capabilities_response.dart';
import 'resource_provider_endpoint_response.dart';
import 'resource_provider_manifest_properties_dsts_configuration_response.dart';
import 'resource_provider_manifest_properties_features_rule_response.dart';
import 'resource_provider_manifest_properties_management_response.dart';
import 'resource_provider_manifest_properties_notification_settings_response.dart';
import 'resource_provider_manifest_properties_provider_authentication_response.dart';
import 'resource_provider_manifest_properties_request_header_options_response.dart';
import 'resource_provider_manifest_properties_resource_group_lock_option_during_move_response.dart';
import 'resource_provider_manifest_properties_response_options_response.dart';
import 'resource_provider_manifest_properties_template_deployment_options_response.dart';
import 'resource_provider_service_response.dart';
import 'token_auth_configuration_response.dart';

class const ProviderRegistrationPropertiesResponse({
  /// The capabilities.
  final pulumi.Input<List<ResourceProviderCapabilitiesResponse>?>? capabilities,

  /// The cross tenant token validation.
  final pulumi.Input<String?>? crossTenantTokenValidation,

  /// Custom manifest version.
  final pulumi.Input<String?>? customManifestVersion,

  /// The dsts configuration.
  final pulumi.Input<
    ResourceProviderManifestPropertiesDstsConfigurationResponse?
  >?
  dstsConfiguration,

  /// The enable tenant linked notification.
  final pulumi.Input<bool?>? enableTenantLinkedNotification,

  /// The features rule.
  final pulumi.Input<ResourceProviderManifestPropertiesFeaturesRuleResponse?>?
  featuresRule,

  /// The global notification endpoints.
  final pulumi.Input<List<ResourceProviderEndpointResponse>?>?
  globalNotificationEndpoints,

  /// Legacy namespace.
  final pulumi.Input<String?>? legacyNamespace,

  /// Legacy registrations.
  final pulumi.Input<List<String>?>? legacyRegistrations,

  /// The linked notification rules.
  final pulumi.Input<List<FanoutLinkedNotificationRuleResponse>?>?
  linkedNotificationRules,

  /// The resource provider management.
  final pulumi.Input<ResourceProviderManifestPropertiesManagementResponse?>?
  management,

  /// Management groups global notification endpoints.
  final pulumi.Input<List<ResourceProviderEndpointResponse>?>?
  managementGroupGlobalNotificationEndpoints,

  /// The metadata.
  final pulumi.Input<dynamic>? metadata,

  /// The namespace.
  final pulumi.Input<String?>? namespace,

  /// Notification options.
  final pulumi.Input<String?>? notificationOptions,

  /// Notification settings.
  final pulumi.Input<
    ResourceProviderManifestPropertiesNotificationSettingsResponse?
  >?
  notificationSettings,

  /// The notifications.
  final pulumi.Input<List<NotificationResponse>?>? notifications,

  /// Optional features.
  final pulumi.Input<List<String>?>? optionalFeatures,

  /// The private resource provider configuration.
  final pulumi.Input<
    ProviderRegistrationPropertiesPrivateResourceProviderConfigurationResponse?
  >?
  privateResourceProviderConfiguration,

  /// The provider authentication.
  final pulumi.Input<
    ResourceProviderManifestPropertiesProviderAuthenticationResponse?
  >?
  providerAuthentication,

  /// The provider authorizations.
  final pulumi.Input<List<ResourceProviderAuthorizationResponse>?>?
  providerAuthorizations,

  /// The provider hub metadata.
  final pulumi.Input<
    ProviderRegistrationPropertiesProviderHubMetadataResponse?
  >?
  providerHubMetadata,

  /// The provider type.
  final pulumi.Input<String?>? providerType,

  /// The provider version.
  final pulumi.Input<String?>? providerVersion,

  /// The provisioning state.
  required final pulumi.Input<String> provisioningState,

  /// The request header options.
  final pulumi.Input<
    ResourceProviderManifestPropertiesRequestHeaderOptionsResponse?
  >?
  requestHeaderOptions,

  /// The required features.
  final pulumi.Input<List<String>?>? requiredFeatures,

  /// Resource group lock option during move.
  final pulumi.Input<
    ResourceProviderManifestPropertiesResourceGroupLockOptionDuringMoveResponse?
  >?
  resourceGroupLockOptionDuringMove,

  /// resource hydration accounts
  final pulumi.Input<List<ResourceHydrationAccountResponse>?>?
  resourceHydrationAccounts,

  /// The resource provider authorization rules.
  final pulumi.Input<ResourceProviderAuthorizationRulesResponse?>?
  resourceProviderAuthorizationRules,

  /// Response options.
  final pulumi.Input<
    ResourceProviderManifestPropertiesResponseOptionsResponse?
  >?
  responseOptions,

  /// The service name.
  final pulumi.Input<String?>? serviceName,

  /// The services.
  final pulumi.Input<List<ResourceProviderServiceResponse>?>? services,

  /// The subscription lifecycle notification specifications.
  final pulumi.Input<
    ProviderRegistrationPropertiesSubscriptionLifecycleNotificationSpecificationsResponse?
  >?
  subscriptionLifecycleNotificationSpecifications,

  /// The template deployment options.
  final pulumi.Input<
    ResourceProviderManifestPropertiesTemplateDeploymentOptionsResponse?
  >?
  templateDeploymentOptions,

  /// The token auth configuration.
  final pulumi.Input<TokenAuthConfigurationResponse?>? tokenAuthConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capabilities':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceProviderCapabilitiesResponse>,
            List<Map<String, dynamic>>
          >(
            capabilities,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceProviderCapabilitiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'crossTenantTokenValidation': ?crossTenantTokenValidation,
      'customManifestVersion': ?customManifestVersion,
      'dstsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceProviderManifestPropertiesDstsConfigurationResponse,
            Map<String, dynamic>
          >(dstsConfiguration, (value) => value.toMap()),
      'enableTenantLinkedNotification': ?enableTenantLinkedNotification,
      'featuresRule':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceProviderManifestPropertiesFeaturesRuleResponse,
            Map<String, dynamic>
          >(featuresRule, (value) => value.toMap()),
      'globalNotificationEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceProviderEndpointResponse>,
            List<Map<String, dynamic>>
          >(
            globalNotificationEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceProviderEndpointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'legacyNamespace': ?legacyNamespace,
      'legacyRegistrations': ?legacyRegistrations,
      'linkedNotificationRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<FanoutLinkedNotificationRuleResponse>,
            List<Map<String, dynamic>>
          >(
            linkedNotificationRules,
            (value) =>
                pulumi.Input.encodeList<
                  FanoutLinkedNotificationRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'management':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceProviderManifestPropertiesManagementResponse,
            Map<String, dynamic>
          >(management, (value) => value.toMap()),
      'managementGroupGlobalNotificationEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceProviderEndpointResponse>,
            List<Map<String, dynamic>>
          >(
            managementGroupGlobalNotificationEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceProviderEndpointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metadata': ?metadata,
      'namespace': ?namespace,
      'notificationOptions': ?notificationOptions,
      'notificationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceProviderManifestPropertiesNotificationSettingsResponse,
            Map<String, dynamic>
          >(notificationSettings, (value) => value.toMap()),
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
      'optionalFeatures': ?optionalFeatures,
      'privateResourceProviderConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderRegistrationPropertiesPrivateResourceProviderConfigurationResponse,
            Map<String, dynamic>
          >(privateResourceProviderConfiguration, (value) => value.toMap()),
      'providerAuthentication':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceProviderManifestPropertiesProviderAuthenticationResponse,
            Map<String, dynamic>
          >(providerAuthentication, (value) => value.toMap()),
      'providerAuthorizations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceProviderAuthorizationResponse>,
            List<Map<String, dynamic>>
          >(
            providerAuthorizations,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceProviderAuthorizationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'providerHubMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderRegistrationPropertiesProviderHubMetadataResponse,
            Map<String, dynamic>
          >(providerHubMetadata, (value) => value.toMap()),
      'providerType': ?providerType,
      'providerVersion': ?providerVersion,
      'provisioningState': provisioningState,
      'requestHeaderOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceProviderManifestPropertiesRequestHeaderOptionsResponse,
            Map<String, dynamic>
          >(requestHeaderOptions, (value) => value.toMap()),
      'requiredFeatures': ?requiredFeatures,
      'resourceGroupLockOptionDuringMove':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceProviderManifestPropertiesResourceGroupLockOptionDuringMoveResponse,
            Map<String, dynamic>
          >(resourceGroupLockOptionDuringMove, (value) => value.toMap()),
      'resourceHydrationAccounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceHydrationAccountResponse>,
            List<Map<String, dynamic>>
          >(
            resourceHydrationAccounts,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceHydrationAccountResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceProviderAuthorizationRules':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceProviderAuthorizationRulesResponse,
            Map<String, dynamic>
          >(resourceProviderAuthorizationRules, (value) => value.toMap()),
      'responseOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceProviderManifestPropertiesResponseOptionsResponse,
            Map<String, dynamic>
          >(responseOptions, (value) => value.toMap()),
      'serviceName': ?serviceName,
      'services':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceProviderServiceResponse>,
            List<Map<String, dynamic>>
          >(
            services,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceProviderServiceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subscriptionLifecycleNotificationSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderRegistrationPropertiesSubscriptionLifecycleNotificationSpecificationsResponse,
            Map<String, dynamic>
          >(
            subscriptionLifecycleNotificationSpecifications,
            (value) => value.toMap(),
          ),
      'templateDeploymentOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceProviderManifestPropertiesTemplateDeploymentOptionsResponse,
            Map<String, dynamic>
          >(templateDeploymentOptions, (value) => value.toMap()),
      'tokenAuthConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TokenAuthConfigurationResponse,
            Map<String, dynamic>
          >(tokenAuthConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capabilities: pulumi.decodeOptionalInput(
        map['capabilities'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceProviderCapabilitiesResponse.fromMap,
        ),
      ),
      crossTenantTokenValidation: pulumi.decodeOptionalInput(
        map['crossTenantTokenValidation'],
        pulumi.decodeString,
      ),
      customManifestVersion: pulumi.decodeOptionalInput(
        map['customManifestVersion'],
        pulumi.decodeString,
      ),
      dstsConfiguration: pulumi.decodeOptionalObjectInput(
        map['dstsConfiguration'],
        ResourceProviderManifestPropertiesDstsConfigurationResponse.fromMap,
      ),
      enableTenantLinkedNotification: pulumi.decodeOptionalInput(
        map['enableTenantLinkedNotification'],
        pulumi.decodeBool,
      ),
      featuresRule: pulumi.decodeOptionalObjectInput(
        map['featuresRule'],
        ResourceProviderManifestPropertiesFeaturesRuleResponse.fromMap,
      ),
      globalNotificationEndpoints: pulumi.decodeOptionalInput(
        map['globalNotificationEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceProviderEndpointResponse.fromMap,
        ),
      ),
      legacyNamespace: pulumi.decodeOptionalInput(
        map['legacyNamespace'],
        pulumi.decodeString,
      ),
      legacyRegistrations: pulumi.decodeOptionalInput(
        map['legacyRegistrations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      linkedNotificationRules: pulumi.decodeOptionalInput(
        map['linkedNotificationRules'],
        (value) => pulumi.decodeObjectList(
          value,
          FanoutLinkedNotificationRuleResponse.fromMap,
        ),
      ),
      management: pulumi.decodeOptionalObjectInput(
        map['management'],
        ResourceProviderManifestPropertiesManagementResponse.fromMap,
      ),
      managementGroupGlobalNotificationEndpoints: pulumi.decodeOptionalInput(
        map['managementGroupGlobalNotificationEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceProviderEndpointResponse.fromMap,
        ),
      ),
      metadata: pulumi.decodeOptionalInput(map['metadata'], (value) => value),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      notificationOptions: pulumi.decodeOptionalInput(
        map['notificationOptions'],
        pulumi.decodeString,
      ),
      notificationSettings: pulumi.decodeOptionalObjectInput(
        map['notificationSettings'],
        ResourceProviderManifestPropertiesNotificationSettingsResponse.fromMap,
      ),
      notifications: pulumi.decodeOptionalInput(
        map['notifications'],
        (value) => pulumi.decodeObjectList(value, NotificationResponse.fromMap),
      ),
      optionalFeatures: pulumi.decodeOptionalInput(
        map['optionalFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      privateResourceProviderConfiguration: pulumi.decodeOptionalObjectInput(
        map['privateResourceProviderConfiguration'],
        ProviderRegistrationPropertiesPrivateResourceProviderConfigurationResponse
            .fromMap,
      ),
      providerAuthentication: pulumi.decodeOptionalObjectInput(
        map['providerAuthentication'],
        ResourceProviderManifestPropertiesProviderAuthenticationResponse
            .fromMap,
      ),
      providerAuthorizations: pulumi.decodeOptionalInput(
        map['providerAuthorizations'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceProviderAuthorizationResponse.fromMap,
        ),
      ),
      providerHubMetadata: pulumi.decodeOptionalObjectInput(
        map['providerHubMetadata'],
        ProviderRegistrationPropertiesProviderHubMetadataResponse.fromMap,
      ),
      providerType: pulumi.decodeOptionalInput(
        map['providerType'],
        pulumi.decodeString,
      ),
      providerVersion: pulumi.decodeOptionalInput(
        map['providerVersion'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      requestHeaderOptions: pulumi.decodeOptionalObjectInput(
        map['requestHeaderOptions'],
        ResourceProviderManifestPropertiesRequestHeaderOptionsResponse.fromMap,
      ),
      requiredFeatures: pulumi.decodeOptionalInput(
        map['requiredFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupLockOptionDuringMove: pulumi.decodeOptionalObjectInput(
        map['resourceGroupLockOptionDuringMove'],
        ResourceProviderManifestPropertiesResourceGroupLockOptionDuringMoveResponse
            .fromMap,
      ),
      resourceHydrationAccounts: pulumi.decodeOptionalInput(
        map['resourceHydrationAccounts'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceHydrationAccountResponse.fromMap,
        ),
      ),
      resourceProviderAuthorizationRules: pulumi.decodeOptionalObjectInput(
        map['resourceProviderAuthorizationRules'],
        ResourceProviderAuthorizationRulesResponse.fromMap,
      ),
      responseOptions: pulumi.decodeOptionalObjectInput(
        map['responseOptions'],
        ResourceProviderManifestPropertiesResponseOptionsResponse.fromMap,
      ),
      serviceName: pulumi.decodeOptionalInput(
        map['serviceName'],
        pulumi.decodeString,
      ),
      services: pulumi.decodeOptionalInput(
        map['services'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceProviderServiceResponse.fromMap,
        ),
      ),
      subscriptionLifecycleNotificationSpecifications: pulumi
          .decodeOptionalObjectInput(
            map['subscriptionLifecycleNotificationSpecifications'],
            ProviderRegistrationPropertiesSubscriptionLifecycleNotificationSpecificationsResponse
                .fromMap,
          ),
      templateDeploymentOptions: pulumi.decodeOptionalObjectInput(
        map['templateDeploymentOptions'],
        ResourceProviderManifestPropertiesTemplateDeploymentOptionsResponse
            .fromMap,
      ),
      tokenAuthConfiguration: pulumi.decodeOptionalObjectInput(
        map['tokenAuthConfiguration'],
        TokenAuthConfigurationResponse.fromMap,
      ),
    );
  }
}

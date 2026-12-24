// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fanout_linked_notification_rule.dart';
import 'notification.dart';
import 'provider_registration_properties_private_resource_provider_configuration.dart';
import 'provider_registration_properties_provider_hub_metadata.dart';
import 'provider_registration_properties_subscription_lifecycle_notification_specifications.dart';
import 'resource_hydration_account.dart';
import 'resource_provider_authorization.dart';
import 'resource_provider_authorization_rules.dart';
import 'resource_provider_capabilities.dart';
import 'resource_provider_endpoint.dart';
import 'resource_provider_manifest_properties_dsts_configuration.dart';
import 'resource_provider_manifest_properties_features_rule.dart';
import 'resource_provider_manifest_properties_management.dart';
import 'resource_provider_manifest_properties_notification_settings.dart';
import 'resource_provider_manifest_properties_provider_authentication.dart';
import 'resource_provider_manifest_properties_request_header_options.dart';
import 'resource_provider_manifest_properties_resource_group_lock_option_during_move.dart';
import 'resource_provider_manifest_properties_response_options.dart';
import 'resource_provider_manifest_properties_template_deployment_options.dart';
import 'resource_provider_service.dart';
import 'token_auth_configuration.dart';

class const ProviderRegistrationProperties({
  /// The capabilities.
  final pulumi.Input<List<ResourceProviderCapabilities>?>? capabilities,

  /// The cross tenant token validation.
  final pulumi.Input<dynamic>? crossTenantTokenValidation,

  /// Custom manifest version.
  final pulumi.Input<String?>? customManifestVersion,

  /// The dsts configuration.
  final pulumi.Input<ResourceProviderManifestPropertiesDstsConfiguration?>?
  dstsConfiguration,

  /// The enable tenant linked notification.
  final pulumi.Input<bool?>? enableTenantLinkedNotification,

  /// The features rule.
  final pulumi.Input<ResourceProviderManifestPropertiesFeaturesRule?>?
  featuresRule,

  /// The global notification endpoints.
  final pulumi.Input<List<ResourceProviderEndpoint>?>?
  globalNotificationEndpoints,

  /// Legacy namespace.
  final pulumi.Input<String?>? legacyNamespace,

  /// Legacy registrations.
  final pulumi.Input<List<String>?>? legacyRegistrations,

  /// The linked notification rules.
  final pulumi.Input<List<FanoutLinkedNotificationRule>?>?
  linkedNotificationRules,

  /// The resource provider management.
  final pulumi.Input<ResourceProviderManifestPropertiesManagement?>? management,

  /// Management groups global notification endpoints.
  final pulumi.Input<List<ResourceProviderEndpoint>?>?
  managementGroupGlobalNotificationEndpoints,

  /// The metadata.
  final pulumi.Input<dynamic>? metadata,

  /// The namespace.
  final pulumi.Input<String?>? namespace,

  /// Notification options.
  final pulumi.Input<dynamic>? notificationOptions,

  /// Notification settings.
  final pulumi.Input<ResourceProviderManifestPropertiesNotificationSettings?>?
  notificationSettings,

  /// The notifications.
  final pulumi.Input<List<Notification>?>? notifications,

  /// Optional features.
  final pulumi.Input<List<String>?>? optionalFeatures,

  /// The private resource provider configuration.
  final pulumi.Input<
    ProviderRegistrationPropertiesPrivateResourceProviderConfiguration?
  >?
  privateResourceProviderConfiguration,

  /// The provider authentication.
  final pulumi.Input<ResourceProviderManifestPropertiesProviderAuthentication?>?
  providerAuthentication,

  /// The provider authorizations.
  final pulumi.Input<List<ResourceProviderAuthorization>?>?
  providerAuthorizations,

  /// The provider hub metadata.
  final pulumi.Input<ProviderRegistrationPropertiesProviderHubMetadata?>?
  providerHubMetadata,

  /// The provider type.
  final pulumi.Input<dynamic>? providerType,

  /// The provider version.
  final pulumi.Input<String?>? providerVersion,

  /// The request header options.
  final pulumi.Input<ResourceProviderManifestPropertiesRequestHeaderOptions?>?
  requestHeaderOptions,

  /// The required features.
  final pulumi.Input<List<String>?>? requiredFeatures,

  /// Resource group lock option during move.
  final pulumi.Input<
    ResourceProviderManifestPropertiesResourceGroupLockOptionDuringMove?
  >?
  resourceGroupLockOptionDuringMove,

  /// resource hydration accounts
  final pulumi.Input<List<ResourceHydrationAccount>?>?
  resourceHydrationAccounts,

  /// The resource provider authorization rules.
  final pulumi.Input<ResourceProviderAuthorizationRules?>?
  resourceProviderAuthorizationRules,

  /// Response options.
  final pulumi.Input<ResourceProviderManifestPropertiesResponseOptions?>?
  responseOptions,

  /// The service name.
  final pulumi.Input<String?>? serviceName,

  /// The services.
  final pulumi.Input<List<ResourceProviderService>?>? services,

  /// The subscription lifecycle notification specifications.
  final pulumi.Input<
    ProviderRegistrationPropertiesSubscriptionLifecycleNotificationSpecifications?
  >?
  subscriptionLifecycleNotificationSpecifications,

  /// The template deployment options.
  final pulumi.Input<
    ResourceProviderManifestPropertiesTemplateDeploymentOptions?
  >?
  templateDeploymentOptions,

  /// The token auth configuration.
  final pulumi.Input<TokenAuthConfiguration?>? tokenAuthConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capabilities':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceProviderCapabilities>,
            List<Map<String, dynamic>>
          >(
            capabilities,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceProviderCapabilities,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'crossTenantTokenValidation': ?crossTenantTokenValidation,
      'customManifestVersion': ?customManifestVersion,
      'dstsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceProviderManifestPropertiesDstsConfiguration,
            Map<String, dynamic>
          >(dstsConfiguration, (value) => value.toMap()),
      'enableTenantLinkedNotification': ?enableTenantLinkedNotification,
      'featuresRule':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceProviderManifestPropertiesFeaturesRule,
            Map<String, dynamic>
          >(featuresRule, (value) => value.toMap()),
      'globalNotificationEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceProviderEndpoint>,
            List<Map<String, dynamic>>
          >(
            globalNotificationEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceProviderEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'legacyNamespace': ?legacyNamespace,
      'legacyRegistrations': ?legacyRegistrations,
      'linkedNotificationRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<FanoutLinkedNotificationRule>,
            List<Map<String, dynamic>>
          >(
            linkedNotificationRules,
            (value) =>
                pulumi.Input.encodeList<
                  FanoutLinkedNotificationRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'management':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceProviderManifestPropertiesManagement,
            Map<String, dynamic>
          >(management, (value) => value.toMap()),
      'managementGroupGlobalNotificationEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceProviderEndpoint>,
            List<Map<String, dynamic>>
          >(
            managementGroupGlobalNotificationEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceProviderEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metadata': ?metadata,
      'namespace': ?namespace,
      'notificationOptions': ?notificationOptions,
      'notificationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceProviderManifestPropertiesNotificationSettings,
            Map<String, dynamic>
          >(notificationSettings, (value) => value.toMap()),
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
      'optionalFeatures': ?optionalFeatures,
      'privateResourceProviderConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderRegistrationPropertiesPrivateResourceProviderConfiguration,
            Map<String, dynamic>
          >(privateResourceProviderConfiguration, (value) => value.toMap()),
      'providerAuthentication':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceProviderManifestPropertiesProviderAuthentication,
            Map<String, dynamic>
          >(providerAuthentication, (value) => value.toMap()),
      'providerAuthorizations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceProviderAuthorization>,
            List<Map<String, dynamic>>
          >(
            providerAuthorizations,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceProviderAuthorization,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'providerHubMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderRegistrationPropertiesProviderHubMetadata,
            Map<String, dynamic>
          >(providerHubMetadata, (value) => value.toMap()),
      'providerType': ?providerType,
      'providerVersion': ?providerVersion,
      'requestHeaderOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceProviderManifestPropertiesRequestHeaderOptions,
            Map<String, dynamic>
          >(requestHeaderOptions, (value) => value.toMap()),
      'requiredFeatures': ?requiredFeatures,
      'resourceGroupLockOptionDuringMove':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceProviderManifestPropertiesResourceGroupLockOptionDuringMove,
            Map<String, dynamic>
          >(resourceGroupLockOptionDuringMove, (value) => value.toMap()),
      'resourceHydrationAccounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceHydrationAccount>,
            List<Map<String, dynamic>>
          >(
            resourceHydrationAccounts,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceHydrationAccount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceProviderAuthorizationRules':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceProviderAuthorizationRules,
            Map<String, dynamic>
          >(resourceProviderAuthorizationRules, (value) => value.toMap()),
      'responseOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceProviderManifestPropertiesResponseOptions,
            Map<String, dynamic>
          >(responseOptions, (value) => value.toMap()),
      'serviceName': ?serviceName,
      'services':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceProviderService>,
            List<Map<String, dynamic>>
          >(
            services,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceProviderService,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subscriptionLifecycleNotificationSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderRegistrationPropertiesSubscriptionLifecycleNotificationSpecifications,
            Map<String, dynamic>
          >(
            subscriptionLifecycleNotificationSpecifications,
            (value) => value.toMap(),
          ),
      'templateDeploymentOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceProviderManifestPropertiesTemplateDeploymentOptions,
            Map<String, dynamic>
          >(templateDeploymentOptions, (value) => value.toMap()),
      'tokenAuthConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TokenAuthConfiguration,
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
          ResourceProviderCapabilities.fromMap,
        ),
      ),
      crossTenantTokenValidation: pulumi.decodeOptionalInput(
        map['crossTenantTokenValidation'],
        (value) => value,
      ),
      customManifestVersion: pulumi.decodeOptionalInput(
        map['customManifestVersion'],
        pulumi.decodeString,
      ),
      dstsConfiguration: pulumi.decodeOptionalObjectInput(
        map['dstsConfiguration'],
        ResourceProviderManifestPropertiesDstsConfiguration.fromMap,
      ),
      enableTenantLinkedNotification: pulumi.decodeOptionalInput(
        map['enableTenantLinkedNotification'],
        pulumi.decodeBool,
      ),
      featuresRule: pulumi.decodeOptionalObjectInput(
        map['featuresRule'],
        ResourceProviderManifestPropertiesFeaturesRule.fromMap,
      ),
      globalNotificationEndpoints: pulumi.decodeOptionalInput(
        map['globalNotificationEndpoints'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceProviderEndpoint.fromMap),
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
          FanoutLinkedNotificationRule.fromMap,
        ),
      ),
      management: pulumi.decodeOptionalObjectInput(
        map['management'],
        ResourceProviderManifestPropertiesManagement.fromMap,
      ),
      managementGroupGlobalNotificationEndpoints: pulumi.decodeOptionalInput(
        map['managementGroupGlobalNotificationEndpoints'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceProviderEndpoint.fromMap),
      ),
      metadata: pulumi.decodeOptionalInput(map['metadata'], (value) => value),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      notificationOptions: pulumi.decodeOptionalInput(
        map['notificationOptions'],
        (value) => value,
      ),
      notificationSettings: pulumi.decodeOptionalObjectInput(
        map['notificationSettings'],
        ResourceProviderManifestPropertiesNotificationSettings.fromMap,
      ),
      notifications: pulumi.decodeOptionalInput(
        map['notifications'],
        (value) => pulumi.decodeObjectList(value, Notification.fromMap),
      ),
      optionalFeatures: pulumi.decodeOptionalInput(
        map['optionalFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      privateResourceProviderConfiguration: pulumi.decodeOptionalObjectInput(
        map['privateResourceProviderConfiguration'],
        ProviderRegistrationPropertiesPrivateResourceProviderConfiguration
            .fromMap,
      ),
      providerAuthentication: pulumi.decodeOptionalObjectInput(
        map['providerAuthentication'],
        ResourceProviderManifestPropertiesProviderAuthentication.fromMap,
      ),
      providerAuthorizations: pulumi.decodeOptionalInput(
        map['providerAuthorizations'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceProviderAuthorization.fromMap,
        ),
      ),
      providerHubMetadata: pulumi.decodeOptionalObjectInput(
        map['providerHubMetadata'],
        ProviderRegistrationPropertiesProviderHubMetadata.fromMap,
      ),
      providerType: pulumi.decodeOptionalInput(
        map['providerType'],
        (value) => value,
      ),
      providerVersion: pulumi.decodeOptionalInput(
        map['providerVersion'],
        pulumi.decodeString,
      ),
      requestHeaderOptions: pulumi.decodeOptionalObjectInput(
        map['requestHeaderOptions'],
        ResourceProviderManifestPropertiesRequestHeaderOptions.fromMap,
      ),
      requiredFeatures: pulumi.decodeOptionalInput(
        map['requiredFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupLockOptionDuringMove: pulumi.decodeOptionalObjectInput(
        map['resourceGroupLockOptionDuringMove'],
        ResourceProviderManifestPropertiesResourceGroupLockOptionDuringMove
            .fromMap,
      ),
      resourceHydrationAccounts: pulumi.decodeOptionalInput(
        map['resourceHydrationAccounts'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceHydrationAccount.fromMap),
      ),
      resourceProviderAuthorizationRules: pulumi.decodeOptionalObjectInput(
        map['resourceProviderAuthorizationRules'],
        ResourceProviderAuthorizationRules.fromMap,
      ),
      responseOptions: pulumi.decodeOptionalObjectInput(
        map['responseOptions'],
        ResourceProviderManifestPropertiesResponseOptions.fromMap,
      ),
      serviceName: pulumi.decodeOptionalInput(
        map['serviceName'],
        pulumi.decodeString,
      ),
      services: pulumi.decodeOptionalInput(
        map['services'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceProviderService.fromMap),
      ),
      subscriptionLifecycleNotificationSpecifications: pulumi
          .decodeOptionalObjectInput(
            map['subscriptionLifecycleNotificationSpecifications'],
            ProviderRegistrationPropertiesSubscriptionLifecycleNotificationSpecifications
                .fromMap,
          ),
      templateDeploymentOptions: pulumi.decodeOptionalObjectInput(
        map['templateDeploymentOptions'],
        ResourceProviderManifestPropertiesTemplateDeploymentOptions.fromMap,
      ),
      tokenAuthConfiguration: pulumi.decodeOptionalObjectInput(
        map['tokenAuthConfiguration'],
        TokenAuthConfiguration.fromMap,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_rollout_specification_auto_provision_config_response.dart';
import 'custom_rollout_specification_canary_response.dart';
import 'custom_rollout_specification_provider_registration_response.dart';
import 'resource_type_registration_response.dart';

/// The specification.
class const CustomRolloutPropertiesSpecificationResponse({
  /// The auto provisioning configuration.
  final pulumi.Input<CustomRolloutSpecificationAutoProvisionConfigResponse?>?
  autoProvisionConfig,

  /// The canary region configuration.
  final pulumi.Input<CustomRolloutSpecificationCanaryResponse?>? canary,

  /// The provider registration.
  final pulumi.Input<CustomRolloutSpecificationProviderRegistrationResponse?>?
  providerRegistration,

  /// Whether refreshing subscription registration is enabled or disabled.
  final pulumi.Input<bool?>? refreshSubscriptionRegistration,

  /// The list of ARM regions scoped for the release.
  final pulumi.Input<List<String>?>? releaseScopes,

  /// The resource type registrations.
  final pulumi.Input<List<ResourceTypeRegistrationResponse>?>?
  resourceTypeRegistrations,

  /// Whether release scope validation should be skipped.
  final pulumi.Input<bool?>? skipReleaseScopeValidation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoProvisionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CustomRolloutSpecificationAutoProvisionConfigResponse,
            Map<String, dynamic>
          >(autoProvisionConfig, (value) => value.toMap()),
      'canary':
          ?pulumi.Input.mapOptionalInputValue<
            CustomRolloutSpecificationCanaryResponse,
            Map<String, dynamic>
          >(canary, (value) => value.toMap()),
      'providerRegistration':
          ?pulumi.Input.mapOptionalInputValue<
            CustomRolloutSpecificationProviderRegistrationResponse,
            Map<String, dynamic>
          >(providerRegistration, (value) => value.toMap()),
      'refreshSubscriptionRegistration': ?refreshSubscriptionRegistration,
      'releaseScopes': ?releaseScopes,
      'resourceTypeRegistrations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceTypeRegistrationResponse>,
            List<Map<String, dynamic>>
          >(
            resourceTypeRegistrations,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceTypeRegistrationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'skipReleaseScopeValidation': ?skipReleaseScopeValidation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoProvisionConfig: pulumi.decodeOptionalObjectInput(
        map['autoProvisionConfig'],
        CustomRolloutSpecificationAutoProvisionConfigResponse.fromMap,
      ),
      canary: pulumi.decodeOptionalObjectInput(
        map['canary'],
        CustomRolloutSpecificationCanaryResponse.fromMap,
      ),
      providerRegistration: pulumi.decodeOptionalObjectInput(
        map['providerRegistration'],
        CustomRolloutSpecificationProviderRegistrationResponse.fromMap,
      ),
      refreshSubscriptionRegistration: pulumi.decodeOptionalInput(
        map['refreshSubscriptionRegistration'],
        pulumi.decodeBool,
      ),
      releaseScopes: pulumi.decodeOptionalInput(
        map['releaseScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceTypeRegistrations: pulumi.decodeOptionalInput(
        map['resourceTypeRegistrations'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceTypeRegistrationResponse.fromMap,
        ),
      ),
      skipReleaseScopeValidation: pulumi.decodeOptionalInput(
        map['skipReleaseScopeValidation'],
        pulumi.decodeBool,
      ),
    );
  }
}

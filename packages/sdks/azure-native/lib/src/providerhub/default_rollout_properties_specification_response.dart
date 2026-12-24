// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'default_rollout_specification_auto_provision_config_response.dart';
import 'default_rollout_specification_canary_response.dart';
import 'default_rollout_specification_expedited_rollout_response.dart';
import 'default_rollout_specification_high_traffic_response.dart';
import 'default_rollout_specification_low_traffic_response.dart';
import 'default_rollout_specification_medium_traffic_response.dart';
import 'default_rollout_specification_provider_registration_response.dart';
import 'default_rollout_specification_rest_of_the_world_group_one_response.dart';
import 'default_rollout_specification_rest_of_the_world_group_two_response.dart';
import 'resource_type_registration_response.dart';

/// The default rollout specification.
class const DefaultRolloutPropertiesSpecificationResponse({
  /// The auto provisioning config.
  final pulumi.Input<DefaultRolloutSpecificationAutoProvisionConfigResponse?>?
  autoProvisionConfig,

  /// The canary traffic region configuration.
  final pulumi.Input<DefaultRolloutSpecificationCanaryResponse?>? canary,

  /// The expedited rollout definition.
  final pulumi.Input<DefaultRolloutSpecificationExpeditedRolloutResponse?>?
  expeditedRollout,

  /// The high traffic region configuration.
  final pulumi.Input<DefaultRolloutSpecificationHighTrafficResponse?>?
  highTraffic,

  /// The low traffic region configuration.
  final pulumi.Input<DefaultRolloutSpecificationLowTrafficResponse?>?
  lowTraffic,

  /// The medium traffic region configuration.
  final pulumi.Input<DefaultRolloutSpecificationMediumTrafficResponse?>?
  mediumTraffic,

  /// The provider registration.
  final pulumi.Input<DefaultRolloutSpecificationProviderRegistrationResponse?>?
  providerRegistration,

  /// The resource type registrations.
  final pulumi.Input<List<ResourceTypeRegistrationResponse>?>?
  resourceTypeRegistrations,

  /// The rest of the world group one region configuration.
  final pulumi.Input<
    DefaultRolloutSpecificationRestOfTheWorldGroupOneResponse?
  >?
  restOfTheWorldGroupOne,

  /// The rest of the world group two region configuration.
  final pulumi.Input<
    DefaultRolloutSpecificationRestOfTheWorldGroupTwoResponse?
  >?
  restOfTheWorldGroupTwo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoProvisionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultRolloutSpecificationAutoProvisionConfigResponse,
            Map<String, dynamic>
          >(autoProvisionConfig, (value) => value.toMap()),
      'canary':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultRolloutSpecificationCanaryResponse,
            Map<String, dynamic>
          >(canary, (value) => value.toMap()),
      'expeditedRollout':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultRolloutSpecificationExpeditedRolloutResponse,
            Map<String, dynamic>
          >(expeditedRollout, (value) => value.toMap()),
      'highTraffic':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultRolloutSpecificationHighTrafficResponse,
            Map<String, dynamic>
          >(highTraffic, (value) => value.toMap()),
      'lowTraffic':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultRolloutSpecificationLowTrafficResponse,
            Map<String, dynamic>
          >(lowTraffic, (value) => value.toMap()),
      'mediumTraffic':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultRolloutSpecificationMediumTrafficResponse,
            Map<String, dynamic>
          >(mediumTraffic, (value) => value.toMap()),
      'providerRegistration':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultRolloutSpecificationProviderRegistrationResponse,
            Map<String, dynamic>
          >(providerRegistration, (value) => value.toMap()),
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
      'restOfTheWorldGroupOne':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultRolloutSpecificationRestOfTheWorldGroupOneResponse,
            Map<String, dynamic>
          >(restOfTheWorldGroupOne, (value) => value.toMap()),
      'restOfTheWorldGroupTwo':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultRolloutSpecificationRestOfTheWorldGroupTwoResponse,
            Map<String, dynamic>
          >(restOfTheWorldGroupTwo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoProvisionConfig: pulumi.decodeOptionalObjectInput(
        map['autoProvisionConfig'],
        DefaultRolloutSpecificationAutoProvisionConfigResponse.fromMap,
      ),
      canary: pulumi.decodeOptionalObjectInput(
        map['canary'],
        DefaultRolloutSpecificationCanaryResponse.fromMap,
      ),
      expeditedRollout: pulumi.decodeOptionalObjectInput(
        map['expeditedRollout'],
        DefaultRolloutSpecificationExpeditedRolloutResponse.fromMap,
      ),
      highTraffic: pulumi.decodeOptionalObjectInput(
        map['highTraffic'],
        DefaultRolloutSpecificationHighTrafficResponse.fromMap,
      ),
      lowTraffic: pulumi.decodeOptionalObjectInput(
        map['lowTraffic'],
        DefaultRolloutSpecificationLowTrafficResponse.fromMap,
      ),
      mediumTraffic: pulumi.decodeOptionalObjectInput(
        map['mediumTraffic'],
        DefaultRolloutSpecificationMediumTrafficResponse.fromMap,
      ),
      providerRegistration: pulumi.decodeOptionalObjectInput(
        map['providerRegistration'],
        DefaultRolloutSpecificationProviderRegistrationResponse.fromMap,
      ),
      resourceTypeRegistrations: pulumi.decodeOptionalInput(
        map['resourceTypeRegistrations'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceTypeRegistrationResponse.fromMap,
        ),
      ),
      restOfTheWorldGroupOne: pulumi.decodeOptionalObjectInput(
        map['restOfTheWorldGroupOne'],
        DefaultRolloutSpecificationRestOfTheWorldGroupOneResponse.fromMap,
      ),
      restOfTheWorldGroupTwo: pulumi.decodeOptionalObjectInput(
        map['restOfTheWorldGroupTwo'],
        DefaultRolloutSpecificationRestOfTheWorldGroupTwoResponse.fromMap,
      ),
    );
  }
}

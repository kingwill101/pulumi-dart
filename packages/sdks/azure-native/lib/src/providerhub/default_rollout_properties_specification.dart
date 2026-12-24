// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'default_rollout_specification_auto_provision_config.dart';
import 'default_rollout_specification_canary.dart';
import 'default_rollout_specification_expedited_rollout.dart';
import 'default_rollout_specification_high_traffic.dart';
import 'default_rollout_specification_low_traffic.dart';
import 'default_rollout_specification_medium_traffic.dart';
import 'default_rollout_specification_provider_registration.dart';
import 'default_rollout_specification_rest_of_the_world_group_one.dart';
import 'default_rollout_specification_rest_of_the_world_group_two.dart';
import 'resource_type_registration.dart';

/// The default rollout specification.
class const DefaultRolloutPropertiesSpecification({
  /// The auto provisioning config.
  final pulumi.Input<DefaultRolloutSpecificationAutoProvisionConfig?>?
  autoProvisionConfig,

  /// The canary traffic region configuration.
  final pulumi.Input<DefaultRolloutSpecificationCanary?>? canary,

  /// The expedited rollout definition.
  final pulumi.Input<DefaultRolloutSpecificationExpeditedRollout?>?
  expeditedRollout,

  /// The high traffic region configuration.
  final pulumi.Input<DefaultRolloutSpecificationHighTraffic?>? highTraffic,

  /// The low traffic region configuration.
  final pulumi.Input<DefaultRolloutSpecificationLowTraffic?>? lowTraffic,

  /// The medium traffic region configuration.
  final pulumi.Input<DefaultRolloutSpecificationMediumTraffic?>? mediumTraffic,

  /// The provider registration.
  final pulumi.Input<DefaultRolloutSpecificationProviderRegistration?>?
  providerRegistration,

  /// The resource type registrations.
  final pulumi.Input<List<ResourceTypeRegistration>?>?
  resourceTypeRegistrations,

  /// The rest of the world group one region configuration.
  final pulumi.Input<DefaultRolloutSpecificationRestOfTheWorldGroupOne?>?
  restOfTheWorldGroupOne,

  /// The rest of the world group two region configuration.
  final pulumi.Input<DefaultRolloutSpecificationRestOfTheWorldGroupTwo?>?
  restOfTheWorldGroupTwo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoProvisionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultRolloutSpecificationAutoProvisionConfig,
            Map<String, dynamic>
          >(autoProvisionConfig, (value) => value.toMap()),
      'canary':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultRolloutSpecificationCanary,
            Map<String, dynamic>
          >(canary, (value) => value.toMap()),
      'expeditedRollout':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultRolloutSpecificationExpeditedRollout,
            Map<String, dynamic>
          >(expeditedRollout, (value) => value.toMap()),
      'highTraffic':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultRolloutSpecificationHighTraffic,
            Map<String, dynamic>
          >(highTraffic, (value) => value.toMap()),
      'lowTraffic':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultRolloutSpecificationLowTraffic,
            Map<String, dynamic>
          >(lowTraffic, (value) => value.toMap()),
      'mediumTraffic':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultRolloutSpecificationMediumTraffic,
            Map<String, dynamic>
          >(mediumTraffic, (value) => value.toMap()),
      'providerRegistration':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultRolloutSpecificationProviderRegistration,
            Map<String, dynamic>
          >(providerRegistration, (value) => value.toMap()),
      'resourceTypeRegistrations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceTypeRegistration>,
            List<Map<String, dynamic>>
          >(
            resourceTypeRegistrations,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceTypeRegistration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'restOfTheWorldGroupOne':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultRolloutSpecificationRestOfTheWorldGroupOne,
            Map<String, dynamic>
          >(restOfTheWorldGroupOne, (value) => value.toMap()),
      'restOfTheWorldGroupTwo':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultRolloutSpecificationRestOfTheWorldGroupTwo,
            Map<String, dynamic>
          >(restOfTheWorldGroupTwo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoProvisionConfig: pulumi.decodeOptionalObjectInput(
        map['autoProvisionConfig'],
        DefaultRolloutSpecificationAutoProvisionConfig.fromMap,
      ),
      canary: pulumi.decodeOptionalObjectInput(
        map['canary'],
        DefaultRolloutSpecificationCanary.fromMap,
      ),
      expeditedRollout: pulumi.decodeOptionalObjectInput(
        map['expeditedRollout'],
        DefaultRolloutSpecificationExpeditedRollout.fromMap,
      ),
      highTraffic: pulumi.decodeOptionalObjectInput(
        map['highTraffic'],
        DefaultRolloutSpecificationHighTraffic.fromMap,
      ),
      lowTraffic: pulumi.decodeOptionalObjectInput(
        map['lowTraffic'],
        DefaultRolloutSpecificationLowTraffic.fromMap,
      ),
      mediumTraffic: pulumi.decodeOptionalObjectInput(
        map['mediumTraffic'],
        DefaultRolloutSpecificationMediumTraffic.fromMap,
      ),
      providerRegistration: pulumi.decodeOptionalObjectInput(
        map['providerRegistration'],
        DefaultRolloutSpecificationProviderRegistration.fromMap,
      ),
      resourceTypeRegistrations: pulumi.decodeOptionalInput(
        map['resourceTypeRegistrations'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceTypeRegistration.fromMap),
      ),
      restOfTheWorldGroupOne: pulumi.decodeOptionalObjectInput(
        map['restOfTheWorldGroupOne'],
        DefaultRolloutSpecificationRestOfTheWorldGroupOne.fromMap,
      ),
      restOfTheWorldGroupTwo: pulumi.decodeOptionalObjectInput(
        map['restOfTheWorldGroupTwo'],
        DefaultRolloutSpecificationRestOfTheWorldGroupTwo.fromMap,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_fleet_default_member_config_policycontroller_policy_controller_hub_config.dart';

class const FeatureFleetDefaultMemberConfigPolicycontroller({
  /// Configuration of Policy Controller
  /// Structure is documented below.
  required final pulumi.Input<
    FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfig
  >
  policyControllerHubConfig,

  /// Configures the version of Policy Controller
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyControllerHubConfig':
          pulumi.Input.mapInputValue<
            FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfig,
            Map<String, dynamic>
          >(policyControllerHubConfig, (value) => value.toMap()),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyControllerHubConfig: pulumi.decodeObjectInput(
        map['policyControllerHubConfig'],
        FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfig
            .fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

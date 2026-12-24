// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_membership_policycontroller_policy_controller_hub_config.dart';

class const FeatureMembershipPolicycontroller({
  /// Policy Controller configuration for the cluster. Structure is documented below.
  required final pulumi.Input<
    FeatureMembershipPolicycontrollerPolicyControllerHubConfig
  >
  policyControllerHubConfig,

  /// Version of Policy Controller to install. Defaults to the latest version.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyControllerHubConfig':
          pulumi.Input.mapInputValue<
            FeatureMembershipPolicycontrollerPolicyControllerHubConfig,
            Map<String, dynamic>
          >(policyControllerHubConfig, (value) => value.toMap()),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyControllerHubConfig: pulumi.decodeObjectInput(
        map['policyControllerHubConfig'],
        FeatureMembershipPolicycontrollerPolicyControllerHubConfig.fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

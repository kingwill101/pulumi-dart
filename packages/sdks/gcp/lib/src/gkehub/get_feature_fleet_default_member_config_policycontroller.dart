// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_feature_fleet_default_member_config_policycontroller_policy_controller_hub_config.dart';

class const GetFeatureFleetDefaultMemberConfigPolicycontroller({
  /// Configuration of Policy Controller
  required final pulumi.Input<
    List<
      GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfig
    >
  >
  policyControllerHubConfigs,

  /// Configures the version of Policy Controller
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyControllerHubConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfig
            >,
            List<Map<String, dynamic>>
          >(
            policyControllerHubConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyControllerHubConfigs: pulumi.decodeInput(
        map['policyControllerHubConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfig
              .fromMap,
        ),
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}

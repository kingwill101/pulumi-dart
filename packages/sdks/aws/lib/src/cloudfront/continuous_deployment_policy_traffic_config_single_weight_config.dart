// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'continuous_deployment_policy_traffic_config_single_weight_config_session_stickiness_config.dart';

class const ContinuousDeploymentPolicyTrafficConfigSingleWeightConfig({
  /// Session stickiness provides the ability to define multiple requests from a single viewer as a single session. This prevents the potentially inconsistent experience of sending some of a given user's requests to the staging distribution, while others are sent to the primary distribution. Define the session duration using TTL values. See `sessionStickinessConfig`.
  final pulumi.Input<
    ContinuousDeploymentPolicyTrafficConfigSingleWeightConfigSessionStickinessConfig?
  >?
  sessionStickinessConfig,

  /// The percentage of traffic to send to a staging distribution, expressed as a decimal number between `0` and `.15`.
  required final pulumi.Input<double> weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sessionStickinessConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ContinuousDeploymentPolicyTrafficConfigSingleWeightConfigSessionStickinessConfig,
            Map<String, dynamic>
          >(sessionStickinessConfig, (value) => value.toMap()),
      'weight': weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sessionStickinessConfig: pulumi.decodeOptionalObjectInput(
        map['sessionStickinessConfig'],
        ContinuousDeploymentPolicyTrafficConfigSingleWeightConfigSessionStickinessConfig
            .fromMap,
      ),
      weight: pulumi.decodeInput(map['weight'], pulumi.decodeNumber),
    );
  }
}

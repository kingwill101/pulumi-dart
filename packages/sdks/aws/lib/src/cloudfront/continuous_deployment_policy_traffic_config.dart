// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'continuous_deployment_policy_traffic_config_single_header_config.dart';
import 'continuous_deployment_policy_traffic_config_single_weight_config.dart';

class const ContinuousDeploymentPolicyTrafficConfig({
  /// Determines which HTTP requests are sent to the staging distribution. See `singleHeaderConfig`.
  final pulumi.Input<
    ContinuousDeploymentPolicyTrafficConfigSingleHeaderConfig?
  >?
  singleHeaderConfig,

  /// Contains the percentage of traffic to send to the staging distribution. See `singleWeightConfig`.
  final pulumi.Input<
    ContinuousDeploymentPolicyTrafficConfigSingleWeightConfig?
  >?
  singleWeightConfig,

  /// Type of traffic configuration. Valid values are `SingleWeight` and `SingleHeader`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'singleHeaderConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ContinuousDeploymentPolicyTrafficConfigSingleHeaderConfig,
            Map<String, dynamic>
          >(singleHeaderConfig, (value) => value.toMap()),
      'singleWeightConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ContinuousDeploymentPolicyTrafficConfigSingleWeightConfig,
            Map<String, dynamic>
          >(singleWeightConfig, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      singleHeaderConfig: pulumi.decodeOptionalObjectInput(
        map['singleHeaderConfig'],
        ContinuousDeploymentPolicyTrafficConfigSingleHeaderConfig.fromMap,
      ),
      singleWeightConfig: pulumi.decodeOptionalObjectInput(
        map['singleWeightConfig'],
        ContinuousDeploymentPolicyTrafficConfigSingleWeightConfig.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

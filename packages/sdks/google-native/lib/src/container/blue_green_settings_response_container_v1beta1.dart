// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'standard_rollout_policy_response_container_v1beta1.dart';

/// Settings for blue-green upgrade.
class const BlueGreenSettingsResponseContainerV1beta1({
  /// Time needed after draining entire blue pool. After this period, blue pool will be cleaned up.
  required final pulumi.Input<String> nodePoolSoakDuration,

  /// Standard policy for the blue-green upgrade.
  required final pulumi.Input<StandardRolloutPolicyResponseContainerV1beta1>
  standardRolloutPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodePoolSoakDuration': nodePoolSoakDuration,
      'standardRolloutPolicy':
          pulumi.Input.mapInputValue<
            StandardRolloutPolicyResponseContainerV1beta1,
            Map<String, dynamic>
          >(standardRolloutPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodePoolSoakDuration: pulumi.decodeInput(
        map['nodePoolSoakDuration'],
        pulumi.decodeString,
      ),
      standardRolloutPolicy: pulumi.decodeObjectInput(
        map['standardRolloutPolicy'],
        StandardRolloutPolicyResponseContainerV1beta1.fromMap,
      ),
    );
  }
}

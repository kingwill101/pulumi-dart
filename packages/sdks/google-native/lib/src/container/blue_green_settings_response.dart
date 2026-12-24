// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'standard_rollout_policy_response.dart';

/// Settings for blue-green upgrade.
class const BlueGreenSettingsResponse({
  /// Time needed after draining entire blue pool. After this period, blue pool will be cleaned up.
  required final pulumi.Input<String> nodePoolSoakDuration,

  /// Standard policy for the blue-green upgrade.
  required final pulumi.Input<StandardRolloutPolicyResponse>
  standardRolloutPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodePoolSoakDuration': nodePoolSoakDuration,
      'standardRolloutPolicy':
          pulumi.Input.mapInputValue<
            StandardRolloutPolicyResponse,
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
        StandardRolloutPolicyResponse.fromMap,
      ),
    );
  }
}

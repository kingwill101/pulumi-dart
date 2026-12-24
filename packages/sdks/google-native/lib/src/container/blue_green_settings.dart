// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'standard_rollout_policy.dart';

/// Settings for blue-green upgrade.
class const BlueGreenSettings({
  /// Time needed after draining entire blue pool. After this period, blue pool will be cleaned up.
  final pulumi.Input<String?>? nodePoolSoakDuration,

  /// Standard policy for the blue-green upgrade.
  final pulumi.Input<StandardRolloutPolicy?>? standardRolloutPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodePoolSoakDuration': ?nodePoolSoakDuration,
      'standardRolloutPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            StandardRolloutPolicy,
            Map<String, dynamic>
          >(standardRolloutPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodePoolSoakDuration: pulumi.decodeOptionalInput(
        map['nodePoolSoakDuration'],
        pulumi.decodeString,
      ),
      standardRolloutPolicy: pulumi.decodeOptionalObjectInput(
        map['standardRolloutPolicy'],
        StandardRolloutPolicy.fromMap,
      ),
    );
  }
}

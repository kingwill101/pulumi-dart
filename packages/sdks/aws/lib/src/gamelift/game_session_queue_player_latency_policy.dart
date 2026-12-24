// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GameSessionQueuePlayerLatencyPolicy({
  /// Maximum latency value that is allowed for any player.
  required final pulumi.Input<int> maximumIndividualPlayerLatencyMilliseconds,

  /// Length of time that the policy is enforced while placing a new game session. Absence of value for this attribute means that the policy is enforced until the queue times out.
  final pulumi.Input<int?>? policyDurationSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maximumIndividualPlayerLatencyMilliseconds':
          maximumIndividualPlayerLatencyMilliseconds,
      'policyDurationSeconds': ?policyDurationSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maximumIndividualPlayerLatencyMilliseconds: pulumi.decodeInput(
        map['maximumIndividualPlayerLatencyMilliseconds'],
        pulumi.decodeInt,
      ),
      policyDurationSeconds: pulumi.decodeOptionalInput(
        map['policyDurationSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}

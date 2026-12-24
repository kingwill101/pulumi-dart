// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A single rollout step with specified traffic allocation.
class const GoogleCloudDialogflowCxV3beta1RolloutConfigRolloutStepResponse({
  /// The name of the rollout step;
  required final pulumi.Input<String> displayName,

  /// The minimum time that this step should last. Should be longer than 1 hour. If not set, the default minimum duration for each step will be 1 hour.
  required final pulumi.Input<String> minDuration,

  /// The percentage of traffic allocated to the flow version of this rollout step. (0%, 100%].
  required final pulumi.Input<int> trafficPercent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'minDuration': minDuration,
      'trafficPercent': trafficPercent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      minDuration: pulumi.decodeInput(map['minDuration'], pulumi.decodeString),
      trafficPercent: pulumi.decodeInput(
        map['trafficPercent'],
        pulumi.decodeInt,
      ),
    );
  }
}

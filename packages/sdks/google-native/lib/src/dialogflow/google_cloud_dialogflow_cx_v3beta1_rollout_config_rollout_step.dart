// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A single rollout step with specified traffic allocation.
class const GoogleCloudDialogflowCxV3beta1RolloutConfigRolloutStep({
  /// The name of the rollout step;
  final pulumi.Input<String?>? displayName,

  /// The minimum time that this step should last. Should be longer than 1 hour. If not set, the default minimum duration for each step will be 1 hour.
  final pulumi.Input<String?>? minDuration,

  /// The percentage of traffic allocated to the flow version of this rollout step. (0%, 100%].
  final pulumi.Input<int?>? trafficPercent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'minDuration': ?minDuration,
      'trafficPercent': ?trafficPercent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      minDuration: pulumi.decodeOptionalInput(
        map['minDuration'],
        pulumi.decodeString,
      ),
      trafficPercent: pulumi.decodeOptionalInput(
        map['trafficPercent'],
        pulumi.decodeInt,
      ),
    );
  }
}

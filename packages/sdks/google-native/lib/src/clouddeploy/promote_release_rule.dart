// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// `PromoteRelease` rule will automatically promote a release from the current target to a specified target.
class const PromoteReleaseRule({
  /// Optional. The starting phase of the rollout created by this operation. Default to the first phase.
  final pulumi.Input<String?>? destinationPhase,

  /// Optional. The ID of the stage in the pipeline to which this `Release` is deploying. If unspecified, default it to the next stage in the promotion flow. The value of this field could be one of the following: * The last segment of a target name. It only needs the ID to determine if the target is one of the stages in the promotion sequence defined in the pipeline. * "@next", the next target in the promotion sequence.
  final pulumi.Input<String?>? destinationTargetId,

  /// ID of the rule. This id must be unique in the `Automation` resource to which this rule belongs. The format is `a-z{0,62}`.
  required final pulumi.Input<String> id,

  /// Optional. How long the release need to be paused until being promoted to the next target.
  final pulumi.Input<String?>? wait,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationPhase': ?destinationPhase,
      'destinationTargetId': ?destinationTargetId,
      'id': id,
      'wait': ?wait,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationPhase: pulumi.decodeOptionalInput(
        map['destinationPhase'],
        pulumi.decodeString,
      ),
      destinationTargetId: pulumi.decodeOptionalInput(
        map['destinationTargetId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      wait: pulumi.decodeOptionalInput(map['wait'], pulumi.decodeString),
    );
  }
}

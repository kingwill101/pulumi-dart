// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutomationRuleTimedPromoteReleaseRule({
  /// Optional. The starting phase of the rollout created by this rule. Default to the first phase.
  final pulumi.Input<String?>? destinationPhase,

  /// Optional. The ID of the stage in the pipeline to which this Release is deploying. If unspecified, default it to the next stage in the promotion flow. The value of this field could be one of the following:
  /// - The last segment of a target name
  /// - "@next", the next target in the promotion sequence"
  final pulumi.Input<String?>? destinationTargetId,

  /// Required. ID of the rule. This id must be unique in the `Automation` resource to which this rule belongs. The format is `a-z{0,62}`.
  required final pulumi.Input<String> id,

  /// Required. Schedule in crontab format. e.g. `0 9 * * 1` for every Monday at 9am.
  required final pulumi.Input<String> schedule,

  /// Required. The time zone in IANA format IANA Time Zone Database (e.g. America/New_York).
  required final pulumi.Input<String> timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationPhase': ?destinationPhase,
      'destinationTargetId': ?destinationTargetId,
      'id': id,
      'schedule': schedule,
      'timeZone': timeZone,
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
      schedule: pulumi.decodeInput(map['schedule'], pulumi.decodeString),
      timeZone: pulumi.decodeInput(map['timeZone'], pulumi.decodeString),
    );
  }
}

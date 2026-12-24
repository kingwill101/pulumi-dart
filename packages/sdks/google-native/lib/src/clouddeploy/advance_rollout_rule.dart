// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The `AdvanceRollout` automation rule will automatically advance a successful Rollout to the next phase.
class const AdvanceRolloutRule({
  /// ID of the rule. This id must be unique in the `Automation` resource to which this rule belongs. The format is `a-z{0,62}`.
  required final pulumi.Input<String> id,

  /// Optional. Proceeds only after phase name matched any one in the list. This value must consist of lower-case letters, numbers, and hyphens, start with a letter and end with a letter or a number, and have a max length of 63 characters. In other words, it must match the following regex: `^[a-z]([a-z0-9-]{0,61}[a-z0-9])?$`.
  final pulumi.Input<List<String>?>? sourcePhases,

  /// Optional. How long to wait after a rollout is finished.
  final pulumi.Input<String?>? wait,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'sourcePhases': ?sourcePhases,
      'wait': ?wait,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      sourcePhases: pulumi.decodeOptionalInput(
        map['sourcePhases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      wait: pulumi.decodeOptionalInput(map['wait'], pulumi.decodeString),
    );
  }
}

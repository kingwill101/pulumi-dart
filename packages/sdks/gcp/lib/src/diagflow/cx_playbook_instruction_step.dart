// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CxPlaybookInstructionStep({
  /// Sub-processing needed to execute the current step.
  /// This field uses JSON data as a string. The value provided must be a valid JSON representation documented in [Step](https://cloud.google.com/dialogflow/cx/docs/reference/rest/v3/projects.locations.agents.playbooks#step).
  final pulumi.Input<String?>? steps,

  /// Step instruction in text format.
  final pulumi.Input<String?>? text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'steps': ?steps, 'text': ?text};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      steps: pulumi.decodeOptionalInput(map['steps'], pulumi.decodeString),
      text: pulumi.decodeOptionalInput(map['text'], pulumi.decodeString),
    );
  }
}

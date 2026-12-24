// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AnalystAgentPersonaSkillReference({
  /// The content of the reference.
  required final pulumi.Input<String> content,

  /// The identifier of the reference within the skill. Use a descriptive
  /// string that reflects the reference's function.
  required final pulumi.Input<String> referenceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'content': content, 'referenceId': referenceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      referenceId: pulumi.decodeInput(map['referenceId'], pulumi.decodeString),
    );
  }
}

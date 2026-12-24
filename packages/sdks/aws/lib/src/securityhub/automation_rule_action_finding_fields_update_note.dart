// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutomationRuleActionFindingFieldsUpdateNote({
  /// The updated note text.
  required final pulumi.Input<String> text,

  /// The principal that updated the note.
  required final pulumi.Input<String> updatedBy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'text': text, 'updatedBy': updatedBy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
      updatedBy: pulumi.decodeInput(map['updatedBy'], pulumi.decodeString),
    );
  }
}

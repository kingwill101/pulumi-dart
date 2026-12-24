// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2modelsIntentSlotPriority({
  /// Priority that Amazon Lex should apply to the slot.
  required final pulumi.Input<int> priority,

  /// Unique identifier of the slot.
  required final pulumi.Input<String> slotId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'priority': priority, 'slotId': slotId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      slotId: pulumi.decodeInput(map['slotId'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2modelsSlotTypeCompositeSlotTypeSettingSubSlot({
  /// Name of a constituent sub slot inside a composite slot.
  required final pulumi.Input<String> name,

  /// Unique identifier assigned to a slot type.
  /// This refers to either a built-in slot type or the unique `slotTypeId` of a custom slot type.
  required final pulumi.Input<String> slotTypeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'slotTypeId': slotTypeId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      slotTypeId: pulumi.decodeInput(map['slotTypeId'], pulumi.decodeString),
    );
  }
}

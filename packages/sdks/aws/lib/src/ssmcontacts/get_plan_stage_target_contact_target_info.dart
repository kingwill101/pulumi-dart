// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPlanStageTargetContactTargetInfo({
  /// ARN of the contact or escalation plan.
  required final pulumi.Input<String> contactId,
  required final pulumi.Input<bool> isEssential,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactId': contactId,
      'isEssential': isEssential,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactId: pulumi.decodeInput(map['contactId'], pulumi.decodeString),
      isEssential: pulumi.decodeInput(map['isEssential'], pulumi.decodeBool),
    );
  }
}

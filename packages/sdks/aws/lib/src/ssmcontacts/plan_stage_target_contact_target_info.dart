// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PlanStageTargetContactTargetInfo({
  /// The ARN of the contact.
  final pulumi.Input<String?>? contactId,

  /// A Boolean value determining if the contact's acknowledgement stops the progress of stages in the plan.
  required final pulumi.Input<bool> isEssential,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactId': ?contactId,
      'isEssential': isEssential,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactId: pulumi.decodeOptionalInput(
        map['contactId'],
        pulumi.decodeString,
      ),
      isEssential: pulumi.decodeInput(map['isEssential'], pulumi.decodeBool),
    );
  }
}

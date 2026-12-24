// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_package_assignment_policy_question_choice_display_value.dart';

class const AccessPackageAssignmentPolicyQuestionChoice({
  /// The actual value of this choice
  required final pulumi.Input<String> actualValue,

  /// The display text of this choice
  required final pulumi.Input<
    AccessPackageAssignmentPolicyQuestionChoiceDisplayValue
  >
  displayValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actualValue': actualValue,
      'displayValue':
          pulumi.Input.mapInputValue<
            AccessPackageAssignmentPolicyQuestionChoiceDisplayValue,
            Map<String, dynamic>
          >(displayValue, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actualValue: pulumi.decodeInput(map['actualValue'], pulumi.decodeString),
      displayValue: pulumi.decodeObjectInput(
        map['displayValue'],
        AccessPackageAssignmentPolicyQuestionChoiceDisplayValue.fromMap,
      ),
    );
  }
}

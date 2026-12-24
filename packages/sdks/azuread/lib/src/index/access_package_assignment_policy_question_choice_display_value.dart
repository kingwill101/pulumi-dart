// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_package_assignment_policy_question_choice_display_value_localized_text.dart';

class const AccessPackageAssignmentPolicyQuestionChoiceDisplayValue({
  /// The default text of this question
  required final pulumi.Input<String> defaultText,

  /// The localized text of this question
  final pulumi.Input<
    List<AccessPackageAssignmentPolicyQuestionChoiceDisplayValueLocalizedText>?
  >?
  localizedTexts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultText': defaultText,
      'localizedTexts':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AccessPackageAssignmentPolicyQuestionChoiceDisplayValueLocalizedText
            >,
            List<Map<String, dynamic>>
          >(
            localizedTexts,
            (value) =>
                pulumi.Input.encodeList<
                  AccessPackageAssignmentPolicyQuestionChoiceDisplayValueLocalizedText,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultText: pulumi.decodeInput(map['defaultText'], pulumi.decodeString),
      localizedTexts: pulumi.decodeOptionalInput(
        map['localizedTexts'],
        (value) => pulumi.decodeObjectList(
          value,
          AccessPackageAssignmentPolicyQuestionChoiceDisplayValueLocalizedText
              .fromMap,
        ),
      ),
    );
  }
}

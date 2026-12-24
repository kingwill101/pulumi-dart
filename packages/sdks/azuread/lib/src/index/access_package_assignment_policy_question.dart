// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_package_assignment_policy_question_choice.dart';
import 'access_package_assignment_policy_question_text.dart';

class const AccessPackageAssignmentPolicyQuestion({
  /// One or more blocks configuring a choice to the question, as documented below.
  final pulumi.Input<List<AccessPackageAssignmentPolicyQuestionChoice>?>?
  choices,

  /// Whether this question is required.
  final pulumi.Input<bool?>? required,

  /// The sequence number of this question.
  final pulumi.Input<int?>? sequence,

  /// A block describing the content of this question, as documented below.
  required final pulumi.Input<AccessPackageAssignmentPolicyQuestionText> text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'choices':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessPackageAssignmentPolicyQuestionChoice>,
            List<Map<String, dynamic>>
          >(
            choices,
            (value) =>
                pulumi.Input.encodeList<
                  AccessPackageAssignmentPolicyQuestionChoice,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'required': ?required,
      'sequence': ?sequence,
      'text':
          pulumi.Input.mapInputValue<
            AccessPackageAssignmentPolicyQuestionText,
            Map<String, dynamic>
          >(text, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      choices: pulumi.decodeOptionalInput(
        map['choices'],
        (value) => pulumi.decodeObjectList(
          value,
          AccessPackageAssignmentPolicyQuestionChoice.fromMap,
        ),
      ),
      required: pulumi.decodeOptionalInput(map['required'], pulumi.decodeBool),
      sequence: pulumi.decodeOptionalInput(map['sequence'], pulumi.decodeInt),
      text: pulumi.decodeObjectInput(
        map['text'],
        AccessPackageAssignmentPolicyQuestionText.fromMap,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scoping_question_response.dart';

/// Result data returned by getReportScopingQuestions.
class const GetReportScopingQuestionsResult({
  /// List of scoping questions.
  final List<ScopingQuestionResponse>? questions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'questions': ?switch (questions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ScopingQuestionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      questions: pulumi.decodeOptional(
        map['questions'],
        (value) =>
            pulumi.decodeObjectList(value, ScopingQuestionResponse.fromMap),
      ),
    );
  }
}

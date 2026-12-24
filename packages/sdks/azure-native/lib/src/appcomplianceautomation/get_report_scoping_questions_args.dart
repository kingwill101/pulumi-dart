// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appcomplianceautomation_get_report_scoping_questions_args_doc}
/// Arguments for getReportScopingQuestions.
/// {@endtemplate}
/// {@macro pulumi_appcomplianceautomation_get_report_scoping_questions_args_doc}
class const GetReportScopingQuestionsArgs({
  /// Report Name.
  required final pulumi.Input<String> reportName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'reportName': reportName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      reportName: pulumi.decodeInput(map['reportName'], pulumi.decodeString),
    );
  }
}

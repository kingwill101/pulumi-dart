// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appcomplianceautomation_get_report_args_doc}
/// Arguments for getReport.
/// {@endtemplate}
/// {@macro pulumi_appcomplianceautomation_get_report_args_doc}
class const GetReportArgs({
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

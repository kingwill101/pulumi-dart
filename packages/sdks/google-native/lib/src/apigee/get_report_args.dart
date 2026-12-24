// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_report_args_doc}
/// Arguments for getReport.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_report_args_doc}
class const GetReportArgs({
  required final pulumi.Input<String> organizationId,
  required final pulumi.Input<String> reportId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organizationId': organizationId,
      'reportId': reportId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      reportId: pulumi.decodeInput(map['reportId'], pulumi.decodeString),
    );
  }
}

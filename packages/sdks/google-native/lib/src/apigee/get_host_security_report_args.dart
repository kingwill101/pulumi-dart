// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_host_security_report_args_doc}
/// Arguments for getHostSecurityReport.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_host_security_report_args_doc}
class const GetHostSecurityReportArgs({
  required final pulumi.Input<String> hostSecurityReportId,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostSecurityReportId': hostSecurityReportId,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostSecurityReportId: pulumi.decodeInput(
        map['hostSecurityReportId'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}

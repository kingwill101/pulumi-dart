// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_security_report_args_doc}
/// Arguments for getSecurityReport.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_security_report_args_doc}
class const GetSecurityReportArgs({
  required final pulumi.Input<String> environmentId,
  required final pulumi.Input<String> organizationId,
  required final pulumi.Input<String> securityReportId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentId': environmentId,
      'organizationId': organizationId,
      'securityReportId': securityReportId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      securityReportId: pulumi.decodeInput(
        map['securityReportId'],
        pulumi.decodeString,
      ),
    );
  }
}

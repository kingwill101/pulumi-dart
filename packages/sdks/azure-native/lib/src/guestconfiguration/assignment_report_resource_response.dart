// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assignment_report_resource_compliance_reason_response.dart';

/// The guest configuration assignment resource.
class const AssignmentReportResourceResponse({
  /// A value indicating compliance status of the machine for the assigned guest configuration.
  required final pulumi.Input<String> complianceStatus,

  /// Properties of a guest configuration assignment resource.
  required final pulumi.Input<dynamic> properties,

  /// Compliance reason and reason code for a resource.
  final pulumi.Input<List<AssignmentReportResourceComplianceReasonResponse>?>?
  reasons,

  /// Name of the guest configuration assignment resource setting.
  required final pulumi.Input<String> resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'complianceStatus': complianceStatus,
      'properties': properties,
      'reasons':
          ?pulumi.Input.mapOptionalInputValue<
            List<AssignmentReportResourceComplianceReasonResponse>,
            List<Map<String, dynamic>>
          >(
            reasons,
            (value) =>
                pulumi.Input.encodeList<
                  AssignmentReportResourceComplianceReasonResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceId': resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      complianceStatus: pulumi.decodeInput(
        map['complianceStatus'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      reasons: pulumi.decodeOptionalInput(
        map['reasons'],
        (value) => pulumi.decodeObjectList(
          value,
          AssignmentReportResourceComplianceReasonResponse.fromMap,
        ),
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
    );
  }
}

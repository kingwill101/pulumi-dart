// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assignment_info_response.dart';
import 'assignment_report_resource_response.dart';
import 'vminfo_response.dart';

class const AssignmentReportResponse({
  /// Configuration details of the guest configuration assignment.
  final pulumi.Input<AssignmentInfoResponse?>? assignment,

  /// A value indicating compliance status of the machine for the assigned guest configuration.
  required final pulumi.Input<String> complianceStatus,

  /// End date and time of the guest configuration assignment compliance status check.
  required final pulumi.Input<String> endTime,

  /// ARM resource id of the report for the guest configuration assignment.
  required final pulumi.Input<String> id,

  /// Type of report, Consistency or Initial
  required final pulumi.Input<String> operationType,

  /// GUID that identifies the guest configuration assignment report under a subscription, resource group.
  required final pulumi.Input<String> reportId,

  /// The list of resources for which guest configuration assignment compliance is checked.
  final pulumi.Input<List<AssignmentReportResourceResponse>?>? resources,

  /// Start date and time of the guest configuration assignment compliance status check.
  required final pulumi.Input<String> startTime,

  /// Information about the VM.
  final pulumi.Input<VMInfoResponse?>? vm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignment':
          ?pulumi.Input.mapOptionalInputValue<
            AssignmentInfoResponse,
            Map<String, dynamic>
          >(assignment, (value) => value.toMap()),
      'complianceStatus': complianceStatus,
      'endTime': endTime,
      'id': id,
      'operationType': operationType,
      'reportId': reportId,
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            List<AssignmentReportResourceResponse>,
            List<Map<String, dynamic>>
          >(
            resources,
            (value) =>
                pulumi.Input.encodeList<
                  AssignmentReportResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'startTime': startTime,
      'vm':
          ?pulumi.Input.mapOptionalInputValue<
            VMInfoResponse,
            Map<String, dynamic>
          >(vm, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignment: pulumi.decodeOptionalObjectInput(
        map['assignment'],
        AssignmentInfoResponse.fromMap,
      ),
      complianceStatus: pulumi.decodeInput(
        map['complianceStatus'],
        pulumi.decodeString,
      ),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      operationType: pulumi.decodeInput(
        map['operationType'],
        pulumi.decodeString,
      ),
      reportId: pulumi.decodeInput(map['reportId'], pulumi.decodeString),
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        (value) => pulumi.decodeObjectList(
          value,
          AssignmentReportResourceResponse.fromMap,
        ),
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      vm: pulumi.decodeOptionalObjectInput(map['vm'], VMInfoResponse.fromMap),
    );
  }
}

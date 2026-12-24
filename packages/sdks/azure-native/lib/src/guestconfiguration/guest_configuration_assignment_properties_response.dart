// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assignment_report_response.dart';
import 'guest_configuration_navigation_response.dart';
import 'vmssvminfo_response.dart';

/// Guest configuration assignment properties.
class const GuestConfigurationAssignmentPropertiesResponse({
  /// Combined hash of the configuration package and parameters.
  required final pulumi.Input<String> assignmentHash,

  /// A value indicating compliance status of the machine for the assigned guest configuration.
  required final pulumi.Input<String> complianceStatus,

  /// The source which initiated the guest configuration assignment. Ex: Azure Policy
  final pulumi.Input<String?>? context,

  /// The guest configuration to assign.
  final pulumi.Input<GuestConfigurationNavigationResponse?>? guestConfiguration,

  /// Date and time when last compliance status was checked.
  required final pulumi.Input<String> lastComplianceStatusChecked,

  /// Last reported guest configuration assignment report.
  final pulumi.Input<AssignmentReportResponse?>? latestAssignmentReport,

  /// Id of the latest report for the guest configuration assignment.
  required final pulumi.Input<String> latestReportId,

  /// parameter hash for the guest configuration assignment.
  required final pulumi.Input<String> parameterHash,

  /// The provisioning state, which only appears in the response.
  required final pulumi.Input<String> provisioningState,

  /// Type of the resource - VMSS / VM
  required final pulumi.Input<String> resourceType,

  /// VM resource Id.
  required final pulumi.Input<String> targetResourceId,

  /// The list of VM Compliance data for VMSS
  final pulumi.Input<List<VMSSVMInfoResponse>?>? vmssVMList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignmentHash': assignmentHash,
      'complianceStatus': complianceStatus,
      'context': ?context,
      'guestConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            GuestConfigurationNavigationResponse,
            Map<String, dynamic>
          >(guestConfiguration, (value) => value.toMap()),
      'lastComplianceStatusChecked': lastComplianceStatusChecked,
      'latestAssignmentReport':
          ?pulumi.Input.mapOptionalInputValue<
            AssignmentReportResponse,
            Map<String, dynamic>
          >(latestAssignmentReport, (value) => value.toMap()),
      'latestReportId': latestReportId,
      'parameterHash': parameterHash,
      'provisioningState': provisioningState,
      'resourceType': resourceType,
      'targetResourceId': targetResourceId,
      'vmssVMList':
          ?pulumi.Input.mapOptionalInputValue<
            List<VMSSVMInfoResponse>,
            List<Map<String, dynamic>>
          >(
            vmssVMList,
            (value) =>
                pulumi.Input.encodeList<
                  VMSSVMInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignmentHash: pulumi.decodeInput(
        map['assignmentHash'],
        pulumi.decodeString,
      ),
      complianceStatus: pulumi.decodeInput(
        map['complianceStatus'],
        pulumi.decodeString,
      ),
      context: pulumi.decodeOptionalInput(map['context'], pulumi.decodeString),
      guestConfiguration: pulumi.decodeOptionalObjectInput(
        map['guestConfiguration'],
        GuestConfigurationNavigationResponse.fromMap,
      ),
      lastComplianceStatusChecked: pulumi.decodeInput(
        map['lastComplianceStatusChecked'],
        pulumi.decodeString,
      ),
      latestAssignmentReport: pulumi.decodeOptionalObjectInput(
        map['latestAssignmentReport'],
        AssignmentReportResponse.fromMap,
      ),
      latestReportId: pulumi.decodeInput(
        map['latestReportId'],
        pulumi.decodeString,
      ),
      parameterHash: pulumi.decodeInput(
        map['parameterHash'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      targetResourceId: pulumi.decodeInput(
        map['targetResourceId'],
        pulumi.decodeString,
      ),
      vmssVMList: pulumi.decodeOptionalInput(
        map['vmssVMList'],
        (value) => pulumi.decodeObjectList(value, VMSSVMInfoResponse.fromMap),
      ),
    );
  }
}

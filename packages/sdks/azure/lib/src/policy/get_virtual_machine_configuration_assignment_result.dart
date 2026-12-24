// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getVirtualMachineConfigurationAssignment.
class const GetVirtualMachineConfigurationAssignmentResult({
  /// Combined hash of the configuration package and parameters.
  final String? assignmentHash,

  /// A value indicating compliance status of the machine for the assigned guest configuration. Possible return values are `Compliant`, `NonCompliant` and `Pending`.
  final String? complianceStatus,

  /// The content hash for the Guest Configuration package.
  final String? contentHash,

  /// The content URI where the Guest Configuration package is stored.
  final String? contentUri,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Date and time, in RFC3339 format, when the machines compliance status was last checked.
  final String? lastComplianceStatusChecked,

  /// The ID of the latest report for the guest configuration assignment.
  final String? latestReportId,
  final String? name,
  final String? resourceGroupName,
  final String? virtualMachineName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignmentHash': ?assignmentHash,
      'complianceStatus': ?complianceStatus,
      'contentHash': ?contentHash,
      'contentUri': ?contentUri,
      'id': ?id,
      'lastComplianceStatusChecked': ?lastComplianceStatusChecked,
      'latestReportId': ?latestReportId,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'virtualMachineName': ?virtualMachineName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignmentHash: pulumi.decodeOptional(
        map['assignmentHash'],
        pulumi.decodeString,
      ),
      complianceStatus: pulumi.decodeOptional(
        map['complianceStatus'],
        pulumi.decodeString,
      ),
      contentHash: pulumi.decodeOptional(
        map['contentHash'],
        pulumi.decodeString,
      ),
      contentUri: pulumi.decodeOptional(map['contentUri'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastComplianceStatusChecked: pulumi.decodeOptional(
        map['lastComplianceStatusChecked'],
        pulumi.decodeString,
      ),
      latestReportId: pulumi.decodeOptional(
        map['latestReportId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualMachineName: pulumi.decodeOptional(
        map['virtualMachineName'],
        pulumi.decodeString,
      ),
    );
  }
}

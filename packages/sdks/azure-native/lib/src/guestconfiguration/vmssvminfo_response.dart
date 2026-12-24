// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about VMSS VM
class const VMSSVMInfoResponse({
  /// A value indicating compliance status of the machine for the assigned guest configuration.
  required final pulumi.Input<String> complianceStatus,

  /// Date and time when last compliance status was checked.
  required final pulumi.Input<String> lastComplianceChecked,

  /// Id of the latest report for the guest configuration assignment.
  required final pulumi.Input<String> latestReportId,

  /// UUID of the VM.
  required final pulumi.Input<String> vmId,

  /// Azure resource Id of the VM.
  required final pulumi.Input<String> vmResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'complianceStatus': complianceStatus,
      'lastComplianceChecked': lastComplianceChecked,
      'latestReportId': latestReportId,
      'vmId': vmId,
      'vmResourceId': vmResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      complianceStatus: pulumi.decodeInput(
        map['complianceStatus'],
        pulumi.decodeString,
      ),
      lastComplianceChecked: pulumi.decodeInput(
        map['lastComplianceChecked'],
        pulumi.decodeString,
      ),
      latestReportId: pulumi.decodeInput(
        map['latestReportId'],
        pulumi.decodeString,
      ),
      vmId: pulumi.decodeInput(map['vmId'], pulumi.decodeString),
      vmResourceId: pulumi.decodeInput(
        map['vmResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}

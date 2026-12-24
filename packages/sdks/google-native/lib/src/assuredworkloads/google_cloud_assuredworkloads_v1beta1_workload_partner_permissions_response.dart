// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Permissions granted to the AW Partner SA account for the customer workload
class const GoogleCloudAssuredworkloadsV1beta1WorkloadPartnerPermissionsResponse({
  /// Optional. Allow partner to view violation alerts.
  required final pulumi.Input<bool> assuredWorkloadsMonitoring,

  /// Allow the partner to view inspectability logs and monitoring violations.
  required final pulumi.Input<bool> dataLogsViewer,

  /// Optional. Allow partner to view access approval logs.
  required final pulumi.Input<bool> serviceAccessApprover,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assuredWorkloadsMonitoring': assuredWorkloadsMonitoring,
      'dataLogsViewer': dataLogsViewer,
      'serviceAccessApprover': serviceAccessApprover,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assuredWorkloadsMonitoring: pulumi.decodeInput(
        map['assuredWorkloadsMonitoring'],
        pulumi.decodeBool,
      ),
      dataLogsViewer: pulumi.decodeInput(
        map['dataLogsViewer'],
        pulumi.decodeBool,
      ),
      serviceAccessApprover: pulumi.decodeInput(
        map['serviceAccessApprover'],
        pulumi.decodeBool,
      ),
    );
  }
}

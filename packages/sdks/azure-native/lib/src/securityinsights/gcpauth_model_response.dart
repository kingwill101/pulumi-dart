// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Model for API authentication for all GCP kind connectors.
class const GCPAuthModelResponse({
  /// GCP Project Number
  required final pulumi.Input<String> projectNumber,

  /// GCP Service Account Email
  required final pulumi.Input<String> serviceAccountEmail,

  /// Type of paging
  /// Expected value is 'GCP'.
  required final pulumi.Input<String> type,

  /// GCP Workload Identity Provider ID
  required final pulumi.Input<String> workloadIdentityProviderId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'projectNumber': projectNumber,
      'serviceAccountEmail': serviceAccountEmail,
      'type': type,
      'workloadIdentityProviderId': workloadIdentityProviderId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectNumber: pulumi.decodeInput(
        map['projectNumber'],
        pulumi.decodeString,
      ),
      serviceAccountEmail: pulumi.decodeInput(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      workloadIdentityProviderId: pulumi.decodeInput(
        map['workloadIdentityProviderId'],
        pulumi.decodeString,
      ),
    );
  }
}

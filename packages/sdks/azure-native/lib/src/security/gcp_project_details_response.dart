// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The details about the project represented by the security connector
class const GcpProjectDetailsResponse({
  /// The GCP Project id
  final pulumi.Input<String?>? projectId,

  /// GCP project name
  required final pulumi.Input<String> projectName,

  /// The unique GCP Project number
  final pulumi.Input<String?>? projectNumber,

  /// The GCP workload identity federation pool id
  required final pulumi.Input<String> workloadIdentityPoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'projectId': ?projectId,
      'projectName': projectName,
      'projectNumber': ?projectNumber,
      'workloadIdentityPoolId': workloadIdentityPoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      projectNumber: pulumi.decodeOptionalInput(
        map['projectNumber'],
        pulumi.decodeString,
      ),
      workloadIdentityPoolId: pulumi.decodeInput(
        map['workloadIdentityPoolId'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GCP Defenders CSPM Permissions Management OIDC (Open ID connect) connection configurations
class const DefenderCspmGcpOfferingCiemDiscoveryResponse({
  /// the azure active directory app name used of authenticating against GCP workload identity federation
  final pulumi.Input<String?>? azureActiveDirectoryAppName,

  /// The service account email address in GCP for Permissions Management offering
  final pulumi.Input<String?>? serviceAccountEmailAddress,

  /// The GCP workload identity provider id for Permissions Management offering
  final pulumi.Input<String?>? workloadIdentityProviderId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureActiveDirectoryAppName': ?azureActiveDirectoryAppName,
      'serviceAccountEmailAddress': ?serviceAccountEmailAddress,
      'workloadIdentityProviderId': ?workloadIdentityProviderId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureActiveDirectoryAppName: pulumi.decodeOptionalInput(
        map['azureActiveDirectoryAppName'],
        pulumi.decodeString,
      ),
      serviceAccountEmailAddress: pulumi.decodeOptionalInput(
        map['serviceAccountEmailAddress'],
        pulumi.decodeString,
      ),
      workloadIdentityProviderId: pulumi.decodeOptionalInput(
        map['workloadIdentityProviderId'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The native cloud connection configuration
class const DefenderForContainersGcpOfferingDataPipelineNativeCloudConnectionResponse({
  /// The data collection service account email address in GCP for this offering
  final pulumi.Input<String?>? serviceAccountEmailAddress,

  /// The data collection GCP workload identity provider id for this offering
  final pulumi.Input<String?>? workloadIdentityProviderId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serviceAccountEmailAddress': ?serviceAccountEmailAddress,
      'workloadIdentityProviderId': ?workloadIdentityProviderId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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

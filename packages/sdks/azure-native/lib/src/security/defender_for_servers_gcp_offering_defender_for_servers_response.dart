// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Defender for servers connection configuration
class const DefenderForServersGcpOfferingDefenderForServersResponse({
  /// The service account email address in GCP for this feature
  final pulumi.Input<String?>? serviceAccountEmailAddress,

  /// The workload identity provider id in GCP for this feature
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

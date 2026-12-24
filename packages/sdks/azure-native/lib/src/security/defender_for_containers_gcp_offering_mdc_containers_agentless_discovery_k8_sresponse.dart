// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Microsoft Defender Container agentless discovery configuration
class const DefenderForContainersGcpOfferingMdcContainersAgentlessDiscoveryK8SResponse({
  /// Is Microsoft Defender container agentless discovery enabled
  final pulumi.Input<bool?>? enabled,

  /// The service account email address in GCP for this feature
  final pulumi.Input<String?>? serviceAccountEmailAddress,

  /// The workload identity provider id in GCP for this feature
  final pulumi.Input<String?>? workloadIdentityProviderId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'serviceAccountEmailAddress': ?serviceAccountEmailAddress,
      'workloadIdentityProviderId': ?workloadIdentityProviderId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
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

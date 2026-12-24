// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AttachedClusterWorkloadIdentityConfig({
  /// The ID of the OIDC Identity Provider (IdP) associated to
  /// the Workload Identity Pool.
  final pulumi.Input<String?>? identityProvider,

  /// The OIDC issuer URL for this cluster.
  final pulumi.Input<String?>? issuerUri,

  /// The Workload Identity Pool associated to the cluster.
  final pulumi.Input<String?>? workloadPool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityProvider': ?identityProvider,
      'issuerUri': ?issuerUri,
      'workloadPool': ?workloadPool,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityProvider: pulumi.decodeOptionalInput(
        map['identityProvider'],
        pulumi.decodeString,
      ),
      issuerUri: pulumi.decodeOptionalInput(
        map['issuerUri'],
        pulumi.decodeString,
      ),
      workloadPool: pulumi.decodeOptionalInput(
        map['workloadPool'],
        pulumi.decodeString,
      ),
    );
  }
}

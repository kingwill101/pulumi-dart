// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Attestation configurations for isolated VM (e.g. TVM, CVM) of the cluster.
class const IsolatedVmAttestationConfigurationResponse({
  /// Fully qualified Azure resource id of the Microsoft Azure attestation resource associated with this cluster.
  required final pulumi.Input<String> attestationResourceId,

  /// Region specific endpoint for Microsoft Azure Attestation service for the cluster
  required final pulumi.Input<String> attestationServiceEndpoint,

  /// Region specific endpoint for relying party service.
  required final pulumi.Input<String> relyingPartyServiceEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attestationResourceId': attestationResourceId,
      'attestationServiceEndpoint': attestationServiceEndpoint,
      'relyingPartyServiceEndpoint': relyingPartyServiceEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attestationResourceId: pulumi.decodeInput(
        map['attestationResourceId'],
        pulumi.decodeString,
      ),
      attestationServiceEndpoint: pulumi.decodeInput(
        map['attestationServiceEndpoint'],
        pulumi.decodeString,
      ),
      relyingPartyServiceEndpoint: pulumi.decodeInput(
        map['relyingPartyServiceEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}

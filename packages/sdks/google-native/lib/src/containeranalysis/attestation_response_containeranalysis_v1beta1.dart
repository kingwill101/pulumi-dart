// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'generic_signed_attestation_response.dart';
import 'pgp_signed_attestation_response_containeranalysis_v1beta1.dart';

/// Occurrence that represents a single "attestation". The authenticity of an attestation can be verified using the attached signature. If the verifier trusts the public key of the signer, then verifying the signature is sufficient to establish trust. In this circumstance, the authority to which this attestation is attached is primarily useful for look-up (how to find this attestation if you already know the authority and artifact to be verified) and intent (which authority was this attestation intended to sign for).
class const AttestationResponseContaineranalysisV1beta1({
  required final pulumi.Input<GenericSignedAttestationResponse>
  genericSignedAttestation,

  /// A PGP signed attestation.
  required final pulumi.Input<
    PgpSignedAttestationResponseContaineranalysisV1beta1
  >
  pgpSignedAttestation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'genericSignedAttestation':
          pulumi.Input.mapInputValue<
            GenericSignedAttestationResponse,
            Map<String, dynamic>
          >(genericSignedAttestation, (value) => value.toMap()),
      'pgpSignedAttestation':
          pulumi.Input.mapInputValue<
            PgpSignedAttestationResponseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(pgpSignedAttestation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      genericSignedAttestation: pulumi.decodeObjectInput(
        map['genericSignedAttestation'],
        GenericSignedAttestationResponse.fromMap,
      ),
      pgpSignedAttestation: pulumi.decodeObjectInput(
        map['pgpSignedAttestation'],
        PgpSignedAttestationResponseContaineranalysisV1beta1.fromMap,
      ),
    );
  }
}

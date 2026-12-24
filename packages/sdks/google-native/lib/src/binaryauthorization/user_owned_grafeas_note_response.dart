// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attestor_public_key_response.dart';

/// An user owned Grafeas note references a Grafeas Attestation.Authority Note created by the user.
class const UserOwnedGrafeasNoteResponse({
  /// This field will contain the service account email address that this attestor will use as the principal when querying Container Analysis. Attestor administrators must grant this service account the IAM role needed to read attestations from the note_reference in Container Analysis (`containeranalysis.notes.occurrences.viewer`). This email address is fixed for the lifetime of the attestor, but callers should not make any other assumptions about the service account email; future versions may use an email based on a different naming pattern.
  required final pulumi.Input<String> delegationServiceAccountEmail,

  /// The Grafeas resource name of a Attestation.Authority Note, created by the user, in the format: `projects/*/notes/*`. This field may not be updated. An attestation by this attestor is stored as a Grafeas Attestation.Authority Occurrence that names a container image and that links to this Note. Grafeas is an external dependency.
  required final pulumi.Input<String> noteReference,

  /// Optional. Public keys that verify attestations signed by this attestor. This field may be updated. If this field is non-empty, one of the specified public keys must verify that an attestation was signed by this attestor for the image specified in the admission request. If this field is empty, this attestor always returns that no valid attestations exist.
  required final pulumi.Input<List<AttestorPublicKeyResponse>> publicKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delegationServiceAccountEmail': delegationServiceAccountEmail,
      'noteReference': noteReference,
      'publicKeys':
          pulumi.Input.mapInputValue<
            List<AttestorPublicKeyResponse>,
            List<Map<String, dynamic>>
          >(
            publicKeys,
            (value) =>
                pulumi.Input.encodeList<
                  AttestorPublicKeyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delegationServiceAccountEmail: pulumi.decodeInput(
        map['delegationServiceAccountEmail'],
        pulumi.decodeString,
      ),
      noteReference: pulumi.decodeInput(
        map['noteReference'],
        pulumi.decodeString,
      ),
      publicKeys: pulumi.decodeInput(
        map['publicKeys'],
        (value) =>
            pulumi.decodeObjectList(value, AttestorPublicKeyResponse.fromMap),
      ),
    );
  }
}

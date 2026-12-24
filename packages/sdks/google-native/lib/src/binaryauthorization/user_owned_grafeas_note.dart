// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attestor_public_key.dart';

/// An user owned Grafeas note references a Grafeas Attestation.Authority Note created by the user.
class const UserOwnedGrafeasNote({
  /// The Grafeas resource name of a Attestation.Authority Note, created by the user, in the format: `projects/*/notes/*`. This field may not be updated. An attestation by this attestor is stored as a Grafeas Attestation.Authority Occurrence that names a container image and that links to this Note. Grafeas is an external dependency.
  required final pulumi.Input<String> noteReference,

  /// Optional. Public keys that verify attestations signed by this attestor. This field may be updated. If this field is non-empty, one of the specified public keys must verify that an attestation was signed by this attestor for the image specified in the admission request. If this field is empty, this attestor always returns that no valid attestations exist.
  final pulumi.Input<List<AttestorPublicKey>?>? publicKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'noteReference': noteReference,
      'publicKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<AttestorPublicKey>,
            List<Map<String, dynamic>>
          >(
            publicKeys,
            (value) =>
                pulumi.Input.encodeList<
                  AttestorPublicKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      noteReference: pulumi.decodeInput(
        map['noteReference'],
        pulumi.decodeString,
      ),
      publicKeys: pulumi.decodeOptionalInput(
        map['publicKeys'],
        (value) => pulumi.decodeObjectList(value, AttestorPublicKey.fromMap),
      ),
    );
  }
}

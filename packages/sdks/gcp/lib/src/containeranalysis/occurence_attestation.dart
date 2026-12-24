// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'occurence_attestation_signature.dart';

class const OccurenceAttestation({
  /// The serialized payload that is verified by one or
  /// more signatures. A base64-encoded string.
  required final pulumi.Input<String> serializedPayload,

  /// One or more signatures over serializedPayload.
  /// Verifier implementations should consider this attestation
  /// message verified if at least one signature verifies
  /// serializedPayload. See Signature in common.proto for more
  /// details on signature structure and verification.
  /// Structure is documented below.
  required final pulumi.Input<List<OccurenceAttestationSignature>> signatures,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serializedPayload': serializedPayload,
      'signatures':
          pulumi.Input.mapInputValue<
            List<OccurenceAttestationSignature>,
            List<Map<String, dynamic>>
          >(
            signatures,
            (value) =>
                pulumi.Input.encodeList<
                  OccurenceAttestationSignature,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serializedPayload: pulumi.decodeInput(
        map['serializedPayload'],
        pulumi.decodeString,
      ),
      signatures: pulumi.decodeInput(
        map['signatures'],
        (value) => pulumi.decodeObjectList(
          value,
          OccurenceAttestationSignature.fromMap,
        ),
      ),
    );
  }
}

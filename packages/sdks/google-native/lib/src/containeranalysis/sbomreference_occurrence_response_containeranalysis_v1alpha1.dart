// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'envelope_signature_response_containeranalysis_v1alpha1.dart';
import 'sbom_reference_intoto_payload_response_containeranalysis_v1alpha1.dart';

/// The occurrence representing an SBOM reference as applied to a specific resource. The occurrence follows the DSSE specification. See https://github.com/secure-systems-lab/dsse/blob/master/envelope.md for more details.
class const SBOMReferenceOccurrenceResponseContaineranalysisV1alpha1({
  /// The actual payload that contains the SBOM reference data.
  required final pulumi.Input<
    SbomReferenceIntotoPayloadResponseContaineranalysisV1alpha1
  >
  payload,

  /// The kind of payload that SbomReferenceIntotoPayload takes. Since it's in the intoto format, this value is expected to be 'application/vnd.in-toto+json'.
  required final pulumi.Input<String> payloadType,

  /// The signatures over the payload.
  required final pulumi.Input<
    List<EnvelopeSignatureResponseContaineranalysisV1alpha1>
  >
  signatures,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'payload':
          pulumi.Input.mapInputValue<
            SbomReferenceIntotoPayloadResponseContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(payload, (value) => value.toMap()),
      'payloadType': payloadType,
      'signatures':
          pulumi.Input.mapInputValue<
            List<EnvelopeSignatureResponseContaineranalysisV1alpha1>,
            List<Map<String, dynamic>>
          >(
            signatures,
            (value) =>
                pulumi.Input.encodeList<
                  EnvelopeSignatureResponseContaineranalysisV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      payload: pulumi.decodeObjectInput(
        map['payload'],
        SbomReferenceIntotoPayloadResponseContaineranalysisV1alpha1.fromMap,
      ),
      payloadType: pulumi.decodeInput(map['payloadType'], pulumi.decodeString),
      signatures: pulumi.decodeInput(
        map['signatures'],
        (value) => pulumi.decodeObjectList(
          value,
          EnvelopeSignatureResponseContaineranalysisV1alpha1.fromMap,
        ),
      ),
    );
  }
}

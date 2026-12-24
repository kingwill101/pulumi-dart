// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'envelope_signature_response_containeranalysis_v1beta1.dart';

/// MUST match https://github.com/secure-systems-lab/dsse/blob/master/envelope.proto. An authenticated message of arbitrary type.
class const EnvelopeResponseContaineranalysisV1beta1({
  required final pulumi.Input<String> payload,
  required final pulumi.Input<String> payloadType,
  required final pulumi.Input<
    List<EnvelopeSignatureResponseContaineranalysisV1beta1>
  >
  signatures,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'payload': payload,
      'payloadType': payloadType,
      'signatures':
          pulumi.Input.mapInputValue<
            List<EnvelopeSignatureResponseContaineranalysisV1beta1>,
            List<Map<String, dynamic>>
          >(
            signatures,
            (value) =>
                pulumi.Input.encodeList<
                  EnvelopeSignatureResponseContaineranalysisV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      payload: pulumi.decodeInput(map['payload'], pulumi.decodeString),
      payloadType: pulumi.decodeInput(map['payloadType'], pulumi.decodeString),
      signatures: pulumi.decodeInput(
        map['signatures'],
        (value) => pulumi.decodeObjectList(
          value,
          EnvelopeSignatureResponseContaineranalysisV1beta1.fromMap,
        ),
      ),
    );
  }
}

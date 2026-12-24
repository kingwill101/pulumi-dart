// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'envelope_signature_containeranalysis_v1beta1.dart';

/// MUST match https://github.com/secure-systems-lab/dsse/blob/master/envelope.proto. An authenticated message of arbitrary type.
class const EnvelopeContaineranalysisV1beta1({
  final pulumi.Input<String?>? payload,
  final pulumi.Input<String?>? payloadType,
  final pulumi.Input<List<EnvelopeSignatureContaineranalysisV1beta1>?>?
  signatures,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'payload': ?payload,
      'payloadType': ?payloadType,
      'signatures':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvelopeSignatureContaineranalysisV1beta1>,
            List<Map<String, dynamic>>
          >(
            signatures,
            (value) =>
                pulumi.Input.encodeList<
                  EnvelopeSignatureContaineranalysisV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      payload: pulumi.decodeOptionalInput(map['payload'], pulumi.decodeString),
      payloadType: pulumi.decodeOptionalInput(
        map['payloadType'],
        pulumi.decodeString,
      ),
      signatures: pulumi.decodeOptionalInput(
        map['signatures'],
        (value) => pulumi.decodeObjectList(
          value,
          EnvelopeSignatureContaineranalysisV1beta1.fromMap,
        ),
      ),
    );
  }
}
